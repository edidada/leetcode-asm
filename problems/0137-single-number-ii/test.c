#include "test_util.h"

int singleNumber2(int *nums, int numsSize);

int main(void)
{
    int a[] = {2, 2, 3, 2};
    CHECK_EQ_INT(singleNumber2(a, 4), 3);

    int b[] = {0, 1, 0, 1, 0, 1, 99};
    CHECK_EQ_INT(singleNumber2(b, 7), 99);

    int c[] = {1};
    CHECK_EQ_INT(singleNumber2(c, 1), 1);

    int d[] = {-2, -2, 1, 1, -2, 1, -3};
    CHECK_EQ_INT(singleNumber2(d, 7), -3);

    puts("137. Single Number II: OK");
    return 0;
}
