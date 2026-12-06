#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int waysToSplitArray(int *nums, int numsSize);

int main(void)
{
    int a1[] = {10, 4, -8, -8, 6};
    CHECK_EQ_INT(waysToSplitArray(a1, 5), 3);

    int a2[] = {2, 3, 1, 0};
    CHECK_EQ_INT(waysToSplitArray(a2, 4), 2);

    int a3[] = {0, 0, 0, 0};
    CHECK_EQ_INT(waysToSplitArray(a3, 4), 3);

    int a4[] = {-1};
    CHECK_EQ_INT(waysToSplitArray(a4, 1), 0);

    int a5[] = {1, -1};
    CHECK_EQ_INT(waysToSplitArray(a5, 2), 1);

    int a6[] = {1, 1};
    CHECK_EQ_INT(waysToSplitArray(a6, 2), 1);

    puts("2270. Number of Ways to Split Array: OK");
    return 0;
}
