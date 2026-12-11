#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

long long countFairPairs(int *nums, int numsSize, int lower, int upper);

int main(void)
{
    int a[] = {0, 1, 7, 4, 4, 5};
    CHECK_EQ_INT(countFairPairs(a, 6, 3, 6), 6);

    int b[] = {1, 7, 9, 2, 5};
    CHECK_EQ_INT(countFairPairs(b, 5, 11, 11), 1);

    int c[] = {0, 0, 0};
    CHECK_EQ_INT(countFairPairs(c, 3, 0, 0), 3);

    int d[] = {1, 2, 3};
    CHECK_EQ_INT(countFairPairs(d, 3, 10, 20), 0);

    int e[] = {-1, 0, 1};
    CHECK_EQ_INT(countFairPairs(e, 3, -1, 1), 3);

    puts("2563. Count the Number of Fair Pairs: OK");
    return 0;
}
