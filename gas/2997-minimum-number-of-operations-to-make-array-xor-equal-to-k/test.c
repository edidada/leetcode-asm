#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int minOperationsXor(int *nums, int numsSize, int k);

int main(void)
{
    int a1[] = {2, 1, 3, 4};
    CHECK_EQ_INT(minOperationsXor(a1, 4, 1), 2);

    int a2[] = {2, 0, 2, 0};
    CHECK_EQ_INT(minOperationsXor(a2, 4, 0), 0);

    int a3[] = {3, 2, 1, 4};
    CHECK_EQ_INT(minOperationsXor(a3, 4, 4), 0);

    int a4[] = {1};
    CHECK_EQ_INT(minOperationsXor(a4, 1, 0), 1);

    int a5[] = {0, 0, 0};
    CHECK_EQ_INT(minOperationsXor(a5, 3, 7), 3);

    puts("2997. Minimum Number of Operations to Make Array XOR Equal to K: OK");
    return 0;
}
