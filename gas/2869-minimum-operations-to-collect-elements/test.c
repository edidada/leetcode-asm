#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int minOperationsCollect(int *nums, int numsSize, int k);

int main(void)
{
    int a1[] = {3, 1, 5, 4, 2};
    CHECK_EQ_INT(minOperationsCollect(a1, 5, 2), 4);

    int a2[] = {3, 1, 5, 4, 2};
    CHECK_EQ_INT(minOperationsCollect(a2, 5, 5), 5);

    int a3[] = {5, 4, 1, 2, 3};
    CHECK_EQ_INT(minOperationsCollect(a3, 5, 3), 3);

    int a4[] = {2, 3, 1};
    CHECK_EQ_INT(minOperationsCollect(a4, 3, 1), 1);

    int a5[] = {10, 20, 1, 3, 2};
    CHECK_EQ_INT(minOperationsCollect(a5, 5, 2), 3);

    puts("2869. Minimum Operations to Collect Elements: OK");
    return 0;
}
