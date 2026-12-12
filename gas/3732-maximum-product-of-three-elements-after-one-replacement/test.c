#include "test_util.h"

long long maxProduct(int *nums, int numsSize);

int main(void)
{
    int a1[] = {-5, 7, 0};
    CHECK_EQ_INT(maxProduct(a1, 3), 3500000);

    int a2[] = {-4, -2, -1, -3};
    CHECK_EQ_INT(maxProduct(a2, 4), 1200000);

    int a3[] = {0, 10, 0};
    CHECK_EQ_INT(maxProduct(a3, 3), 0);

    int a4[] = {1, 2, 3};
    CHECK_EQ_INT(maxProduct(a4, 3), 600000);

    puts("3732. Maximum Product of Three Elements After One Replacement: OK");
    return 0;
}
