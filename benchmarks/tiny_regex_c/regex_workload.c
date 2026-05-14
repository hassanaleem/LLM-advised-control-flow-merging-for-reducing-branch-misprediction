#include "re.h"

#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>

#define CORPUS_SIZE 4096
#define DEFAULT_REPEATS 2000000

typedef struct {
  const char* pattern;
  const char* matching_text;
  const char* failing_text;
} RegexCase;

static const RegexCase k_cases[] = {
    {"^[a-z]+[0-9][0-9]$", "order42", "order4x"},
    {"^ERR[0-9]+$", "ERR4096", "WARN4096"},
    {"^[A-Z][a-z]+\\s[A-Z][a-z]+$", "Ada Lovelace", "ada Lovelace"},
    {"^item-[a-f0-9]+$", "item-deadbeef", "item-xyz123"},
    {"^https?://[a-z]+\\.[a-z]+$", "https://tiny.regex", "ftp://tiny.regex"},
    {"^user_\\w+$", "user_alpha_17", "user-alpha-17"},
    {"^v[0-9]+\\.[0-9]+\\.[0-9]+$", "v12.4.19", "v12.4.x"},
    {"^[^,]+,[^,]+,[0-9]+$", "alpha,beta,17", "alpha,beta,gamma"},
};

static const size_t k_case_count = sizeof(k_cases) / sizeof(k_cases[0]);

static uint32_t next_u32(uint32_t* state) {
  uint32_t x = *state;
  x ^= x << 13;
  x ^= x >> 17;
  x ^= x << 5;
  *state = x;
  return x;
}

static long read_repeats(void) {
  const char* raw = getenv("TINY_REGEX_REPEATS");
  if (raw == NULL || raw[0] == '\0') {
    return DEFAULT_REPEATS;
  }

  char* end = NULL;
  long repeats = strtol(raw, &end, 10);
  if (end == raw || repeats <= 0) {
    return DEFAULT_REPEATS;
  }
  return repeats;
}

int main(void) {
  const char* corpus[CORPUS_SIZE];
  unsigned char pattern_ids[CORPUS_SIZE];
  int expected_matches[CORPUS_SIZE];
  uint32_t seed = 0x9e3779b9u;

  for (size_t i = 0; i < CORPUS_SIZE; ++i) {
    uint32_t r = next_u32(&seed);
    size_t pattern_id = r % k_case_count;
    int should_match = ((r >> 8) & 1u) != 0u;

    pattern_ids[i] = (unsigned char)pattern_id;
    expected_matches[i] = should_match;
    corpus[i] = should_match ? k_cases[pattern_id].matching_text
                             : k_cases[pattern_id].failing_text;
  }

  long repeats = read_repeats();
  uint64_t checksum = 0;
  seed = 0x243f6a88u;

  for (long i = 0; i < repeats; ++i) {
    uint32_t r = next_u32(&seed);
    size_t corpus_id = r & (CORPUS_SIZE - 1);
    size_t pattern_id = pattern_ids[corpus_id];
    int match_length = 0;
    re_t regex = re_compile(k_cases[pattern_id].pattern);
    int match_pos = re_matchp(regex, corpus[corpus_id], &match_length);
    int matched = match_pos >= 0;

    checksum += (uint64_t)(matched == expected_matches[corpus_id]);
    checksum += (uint64_t)(match_length + 1) * (uint64_t)(pattern_id + 3);
  }

  printf("%llu\n", (unsigned long long)checksum);
  return 0;
}
