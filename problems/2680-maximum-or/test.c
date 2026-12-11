#include "test_util.h"

long long maximumOr(int *nums, int numsSize, int k);

int main(void)
{
    int a1[] = {12, 9};
    CHECK_EQ_INT(maximumOr(a1, 2, 1), 30);

    int a2[] = {8, 1, 2};
    CHECK_EQ_INT(maximumOr(a2, 3, 2), 35);

    int a3[] = {1};
    CHECK_EQ_INT(maximumOr(a3, 1, 3), 8);

    puts("2680. Maximum OR: OK");
    return 0;
}
