#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int maximumStrongPairXor(int *nums, int numsSize);

int main(void)
{
    int a1[] = {1, 2, 3, 4, 5};
    CHECK_EQ_INT(maximumStrongPairXor(a1, 5), 7);

    int a2[] = {10, 100};
    CHECK_EQ_INT(maximumStrongPairXor(a2, 2), 0);

    int a3[] = {5, 6};
    CHECK_EQ_INT(maximumStrongPairXor(a3, 2), 3);

    int a4[] = {1};
    CHECK_EQ_INT(maximumStrongPairXor(a4, 1), 0);

    int a5[] = {1, 2, 3};
    CHECK_EQ_INT(maximumStrongPairXor(a5, 3), 3);

    puts("2932. Maximum Strong Pair XOR I: OK");
    return 0;
}
