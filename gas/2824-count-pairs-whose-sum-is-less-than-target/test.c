#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int countPairs(int *nums, int numsSize, int target);

int main(void)
{
    int a1[] = {-1, 1, 2, 3, 1};
    CHECK_EQ_INT(countPairs(a1, 5, 2), 3);

    int a2[] = {-6, 2, 5, -2, -7, -1, 3};
    CHECK_EQ_INT(countPairs(a2, 7, -2), 10);

    int a3[] = {0, 0, 0};
    CHECK_EQ_INT(countPairs(a3, 3, 1), 3);

    int a4[] = {1};
    CHECK_EQ_INT(countPairs(a4, 1, 5), 0);

    int a5[] = {5, 5};
    CHECK_EQ_INT(countPairs(a5, 2, 10), 0);

    int a6[] = {5, 5};
    CHECK_EQ_INT(countPairs(a6, 2, 11), 1);

    int a7[] = {-1, -1, -1};
    CHECK_EQ_INT(countPairs(a7, 3, -2), 0);

    puts("2824. Count Pairs Whose Sum is Less than Target: OK");
    return 0;
}
