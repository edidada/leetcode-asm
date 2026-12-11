#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int maximumXOR(int *nums, int numsSize);

int main(void)
{
    int a1[] = {3, 2, 4, 6};
    CHECK_EQ_INT(maximumXOR(a1, 4), 7);

    int a2[] = {1, 2, 3, 4};
    CHECK_EQ_INT(maximumXOR(a2, 4), 7);

    int a3[] = {0};
    CHECK_EQ_INT(maximumXOR(a3, 1), 0);

    int a4[] = {8, 8};
    CHECK_EQ_INT(maximumXOR(a4, 2), 8);

    int a5[] = {0, 0, 0};
    CHECK_EQ_INT(maximumXOR(a5, 3), 0);

    puts("2317. Maximum XOR After Operations: OK");
    return 0;
}
