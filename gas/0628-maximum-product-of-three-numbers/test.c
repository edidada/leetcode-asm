#include "leetcode.h"
#include "test_util.h"

int main(void)
{
    int a1[] = {1, 2, 3};
    CHECK_EQ_INT(maximumProduct(a1, 3), 6);

    int a2[] = {1, 2, 3, 4};
    CHECK_EQ_INT(maximumProduct(a2, 4), 24);

    int a3[] = {-1, -2, -3};
    CHECK_EQ_INT(maximumProduct(a3, 3), -6);

    int a4[] = {-100, -98, -1, 2, 3, 4};
    CHECK_EQ_INT(maximumProduct(a4, 6), 39200);

    int a5[] = {-4, -3, -2, -1, 60};
    CHECK_EQ_INT(maximumProduct(a5, 5), 720);

    puts("628. Maximum Product of Three Numbers: OK");
    return 0;
}
