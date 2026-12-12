#include "test_util.h"

int maxResult(int *nums, int numsSize, int k);

int main(void)
{
    int a[] = {1, -1, -2, 4, -7, 3};
    CHECK_EQ_INT(maxResult(a, 6, 2), 7);
    int b[] = {10, -5, -2, 4, 0, 3};
    CHECK_EQ_INT(maxResult(b, 6, 3), 17);
    int c[] = {1, -5, -20, 4, -1, 3, -6, -3};
    CHECK_EQ_INT(maxResult(c, 8, 2), 0);
    int d[] = {0};
    CHECK_EQ_INT(maxResult(d, 1, 1), 0);
    puts("1696. Jump Game VI: OK");
    return 0;
}
