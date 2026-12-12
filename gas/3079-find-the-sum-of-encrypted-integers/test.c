#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int sumOfEncryptedInt(int *nums, int numsSize);

int main(void)
{
    int a1[] = {1, 2, 3};
    CHECK_EQ_INT(sumOfEncryptedInt(a1, 3), 6);

    int a2[] = {10, 21, 31};
    CHECK_EQ_INT(sumOfEncryptedInt(a2, 3), 66);

    int a3[] = {10};
    CHECK_EQ_INT(sumOfEncryptedInt(a3, 1), 11);

    int a4[] = {0};
    CHECK_EQ_INT(sumOfEncryptedInt(a4, 1), 0);

    int a5[] = {5, 55};
    CHECK_EQ_INT(sumOfEncryptedInt(a5, 2), 60);

    puts("3079. Find the Sum of Encrypted Integers: OK");
    return 0;
}
