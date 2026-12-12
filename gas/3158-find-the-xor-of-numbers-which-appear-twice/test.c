#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int duplicateNumbersXOR(int *nums, int numsSize);

int main(void)
{
    int a1[] = {1, 2, 1, 3};
    CHECK_EQ_INT(duplicateNumbersXOR(a1, 4), 1);

    int a2[] = {1, 2, 3};
    CHECK_EQ_INT(duplicateNumbersXOR(a2, 3), 0);

    int a3[] = {1, 2, 2, 1};
    CHECK_EQ_INT(duplicateNumbersXOR(a3, 4), 3);

    int a4[] = {1, 1};
    CHECK_EQ_INT(duplicateNumbersXOR(a4, 2), 1);

    int a5[] = {2, 2, 3, 3};
    CHECK_EQ_INT(duplicateNumbersXOR(a5, 4), 1);

    puts("3158. Find the XOR of Numbers Which Appear Twice: OK");
    return 0;
}
