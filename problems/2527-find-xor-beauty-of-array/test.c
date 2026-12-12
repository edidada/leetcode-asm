#include "test_util.h"

int xorBeauty(int *nums, int numsSize);

int main(void)
{
    int a1[] = {1, 4};
    CHECK_EQ_INT(xorBeauty(a1, 2), 5);

    int a2[] = {15, 45, 20, 2, 34, 35, 5, 44, 32, 30};
    CHECK_EQ_INT(xorBeauty(a2, 10), 34);

    int a3[] = {7};
    CHECK_EQ_INT(xorBeauty(a3, 1), 7);

    puts("2527. Find Xor-Beauty of Array: OK");
    return 0;
}
