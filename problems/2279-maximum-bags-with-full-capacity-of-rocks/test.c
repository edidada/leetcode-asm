#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int maximumBags(int *capacity, int capacitySize, int *rocks, int rocksSize,
                int additionalRocks);

int main(void)
{
    int c1[] = {2, 3, 4, 5};
    int r1[] = {1, 2, 4, 4};
    CHECK_EQ_INT(maximumBags(c1, 4, r1, 4, 2), 3);

    int c2[] = {10, 2, 2};
    int r2[] = {2, 2, 0};
    CHECK_EQ_INT(maximumBags(c2, 3, r2, 3, 100), 3);

    int c3[] = {10, 2, 2};
    int r3[] = {2, 2, 0};
    CHECK_EQ_INT(maximumBags(c3, 3, r3, 3, 1), 1);

    int c4[] = {1};
    int r4[] = {1};
    CHECK_EQ_INT(maximumBags(c4, 1, r4, 1, 0), 1);

    int c5[] = {1};
    int r5[] = {0};
    CHECK_EQ_INT(maximumBags(c5, 1, r5, 1, 0), 0);

    int c6[] = {5, 5, 5};
    int r6[] = {0, 0, 0};
    CHECK_EQ_INT(maximumBags(c6, 3, r6, 3, 7), 1);

    puts("2279. Maximum Bags With Full Capacity of Rocks: OK");
    return 0;
}
