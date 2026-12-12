#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int maxGoodNumber(int *nums, int numsSize);

int main(void)
{
    int a1[] = {1, 2, 3};
    CHECK_EQ_INT(maxGoodNumber(a1, 3), 30);

    int a2[] = {2, 8, 16};
    CHECK_EQ_INT(maxGoodNumber(a2, 3), 1296);

    int a3[] = {1, 1, 1};
    CHECK_EQ_INT(maxGoodNumber(a3, 3), 7);

    int a4[] = {127, 127, 127};
    CHECK_EQ_INT(maxGoodNumber(a4, 3), 2097151);

    int a5[] = {1, 2, 4};
    CHECK_EQ_INT(maxGoodNumber(a5, 3), 52);

    puts("3309. Maximum Possible Number by Binary Concatenation: OK");
    return 0;
}
