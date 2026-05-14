#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>

#define DEFAULT_PACKETS 20000000L

typedef struct {
    uint32_t src_ip;
    uint32_t dst_ip;
    uint16_t src_port;
    uint16_t dst_port;
    uint8_t protocol;
    uint8_t flags;
    uint16_t length;
} Packet;

static uint32_t next_u32(uint32_t *state) {
    uint32_t x = *state;
    x ^= x << 13;
    x ^= x >> 17;
    x ^= x << 5;
    *state = x;
    return x;
}

static long read_packet_count(void) {
    const char *raw = getenv("PACKET_CLASSIFIER_PACKETS");
    if (raw == NULL || raw[0] == '\0') {
        return DEFAULT_PACKETS;
    }

    char *end = NULL;
    long value = strtol(raw, &end, 10);
    if (end == raw || value <= 0) {
        return DEFAULT_PACKETS;
    }
    return value;
}

static Packet make_packet(uint32_t *state) {
    Packet pkt;
    uint32_t a = next_u32(state);
    uint32_t b = next_u32(state);
    uint32_t c = next_u32(state);

    pkt.src_ip = a;
    pkt.dst_ip = b;
    pkt.src_port = (uint16_t)(c & 0xffffu);
    pkt.dst_port = (uint16_t)((c >> 16) & 0xffffu);
    pkt.protocol = (uint8_t)((a >> 24) % 3u);
    pkt.flags = (uint8_t)((b >> 16) & 0x3fu);
    pkt.length = (uint16_t)(64u + (next_u32(state) & 0x05ffu));
    return pkt;
}

int classify_packet(const Packet *pkt) {
    int action = 0;

    if (pkt->protocol == 0 && pkt->dst_port == 80) {
        action = 10;
    } else if (pkt->protocol == 0 && pkt->dst_port == 443) {
        action = 20;
    } else if (pkt->protocol == 1 && pkt->dst_port == 53) {
        action = 30;
    } else if ((pkt->src_ip & 0xff000000u) == 0x0a000000u) {
        action = 40;
    } else if ((pkt->dst_ip & 0xffff0000u) == 0xc0a80000u) {
        action = 50;
    } else if ((pkt->flags & 0x12u) == 0x12u) {
        action = 60;
    } else if ((pkt->flags & 0x04u) != 0) {
        action = 70;
    } else if (pkt->length < 128) {
        action = 80;
    } else if (pkt->src_port < 1024) {
        action = 90;
    } else if (pkt->dst_port > 49151) {
        action = 100;
    } else {
        action = 110;
    }

    if ((pkt->src_ip ^ pkt->dst_ip) & 0x00010000u) {
        action += 3;
    } else {
        action += 7;
    }

    if ((pkt->src_port ^ pkt->dst_port) & 0x20u) {
        action += 11;
    } else {
        action += 13;
    }

    return action;
}

int main(void) {
    long packets = read_packet_count();
    uint32_t state = 0x7f4a7c15u;
    uint64_t checksum = 0;

    for (long i = 0; i < packets; ++i) {
        Packet pkt = make_packet(&state);
        checksum += (uint32_t)classify_packet(&pkt);
        checksum ^= (uint64_t)state << (i & 7);
    }

    printf("%llu\n", (unsigned long long)checksum);
    return 0;
}
