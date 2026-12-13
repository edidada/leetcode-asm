#include "leetcode.h"
#include "test_util.h"

int main(void)
{
    int a1[] = {1000, 100, 10, 2};
    CHECK_STR_EQ(optimalDivision(a1, 4), "1000/(100/10/2)");

    int a2[] = {2, 3, 4};
    CHECK_STR_EQ(optimalDivision(a2, 3), "2/(3/4)");

    int a3[] = {2};
    CHECK_STR_EQ(optimalDivision(a3, 1), "2");

    int a4[] = {2, 3};
    CHECK_STR_EQ(optimalDivision(a4, 2), "2/3");

    puts("553. Optimal Division: OK");
    return 0;
}