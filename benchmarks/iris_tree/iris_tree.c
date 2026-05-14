#include <errno.h>
#include <stdio.h>
#include <stdlib.h>

#define IRIS_CLASS_COUNT 3
#define DEFAULT_IRIS_REPEATS 1000000L

typedef struct IrisSample {
    double sepal_length;
    double sepal_width;
    double petal_length;
    double petal_width;
    int expected_class;
} IrisSample;

static const IrisSample kIrisDataset[] = {
    {7.0, 3.2, 4.7, 1.4, 1},
    {5.1, 3.5, 1.4, 0.2, 0},
    {6.3, 3.3, 6.0, 2.5, 2},
    {4.9, 3.0, 1.4, 0.2, 0},
    {6.4, 3.2, 4.5, 1.5, 1},
    {5.8, 2.7, 5.1, 1.9, 2},
    {4.7, 3.2, 1.3, 0.2, 0},
    {6.9, 3.1, 4.9, 1.5, 1},
    {7.1, 3.0, 5.9, 2.1, 2},
    {4.6, 3.1, 1.5, 0.2, 0},
    {5.5, 2.3, 4.0, 1.3, 1},
    {6.3, 2.9, 5.6, 1.8, 2},
    {5.0, 3.6, 1.4, 0.2, 0},
    {6.5, 2.8, 4.6, 1.5, 1},
    {6.5, 3.0, 5.8, 2.2, 2},
    {5.4, 3.9, 1.7, 0.4, 0},
    {5.7, 2.8, 4.5, 1.3, 1},
    {7.6, 3.0, 6.6, 2.1, 2},
    {4.6, 3.4, 1.4, 0.3, 0},
    {6.3, 3.3, 4.7, 1.6, 1},
    {6.7, 3.1, 5.6, 2.4, 2},
    {5.0, 3.4, 1.5, 0.2, 0},
    {4.9, 2.4, 3.3, 1.0, 1},
    {6.9, 3.1, 5.4, 2.1, 2},
};

static int predict_iris(double sepal_length, double sepal_width,
                        double petal_length, double petal_width) {
    (void)sepal_length;
    (void)sepal_width;

    if (petal_length <= 2.45) {
        return 0;
    }

    if (petal_width <= 1.75) {
        if (petal_length <= 4.95) {
            if (petal_width <= 1.65) {
                return 1;
            }
            return 2;
        }
        return 2;
    }

    return 2;
}

static long parse_repeat_count(void) {
    const char *env_value = getenv("IRIS_REPEATS");
    char *end = NULL;
    long repeats = DEFAULT_IRIS_REPEATS;

    if (env_value == NULL || *env_value == '\0') {
        return repeats;
    }

    errno = 0;
    repeats = strtol(env_value, &end, 10);
    if (errno != 0 || end == env_value || *end != '\0' || repeats <= 0) {
        fprintf(stderr,
                "Invalid IRIS_REPEATS value '%s'. Expected a positive integer.\n",
                env_value);
        exit(2);
    }

    return repeats;
}

static unsigned int run_iris_dataset(long repeats) {
    const size_t sample_count = sizeof(kIrisDataset) / sizeof(kIrisDataset[0]);
    unsigned long long total_predictions =
        (unsigned long long)repeats * (unsigned long long)sample_count;
    unsigned long long correct_predictions = 0;
    unsigned long long class_counts[IRIS_CLASS_COUNT] = {0, 0, 0};
    unsigned int checksum = 0;

    for (long repeat = 0; repeat < repeats; ++repeat) {
        for (size_t i = 0; i < sample_count; ++i) {
            size_t sample_index = (i + (size_t)repeat) % sample_count;
            const IrisSample *sample = &kIrisDataset[sample_index];
            int predicted = predict_iris(sample->sepal_length, sample->sepal_width,
                                         sample->petal_length, sample->petal_width);

            if (predicted == sample->expected_class) {
                ++correct_predictions;
            }
            ++class_counts[predicted];
            checksum = (checksum * 131u) + (unsigned int)(predicted + 1) +
                       (unsigned int)(sample->expected_class * 17);
        }
    }

    printf("dataset_size=%zu repeats=%ld total_predictions=%llu\n",
           sample_count, repeats, total_predictions);
    printf("accuracy=%llu/%llu predicted_counts=[%llu,%llu,%llu]\n",
           correct_predictions, total_predictions,
           class_counts[0], class_counts[1], class_counts[2]);
    printf("checksum=%u\n", checksum);

    return checksum;
}

int main(void) {
    (void)run_iris_dataset(parse_repeat_count());
    return 0;
}
