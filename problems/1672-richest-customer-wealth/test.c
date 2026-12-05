#include "leetcode.h"
#include "test_util.h"

int main(void)
{
    int r1[] = {1, 2, 3};
    int r2[] = {3, 2, 1};
    int *a1[] = {r1, r2};
    int c1[] = {3, 3};
    CHECK_EQ_INT(maximumWealth(a1, 2, c1), 6);

    int r3[] = {1, 5};
    int r4[] = {7, 3};
    int r5[] = {3, 5};
    int *a2[] = {r3, r4, r5};
    int c2[] = {2, 2, 2};
    CHECK_EQ_INT(maximumWealth(a2, 3, c2), 10);

    int r6[] = {2, 8, 7};
    int r7[] = {7, 1, 3};
    int r8[] = {1, 9, 5};
    int *a3[] = {r6, r7, r8};
    int c3[] = {3, 3, 3};
    CHECK_EQ_INT(maximumWealth(a3, 3, c3), 17);

    int r9[] = {5};
    int *a4[] = {r9};
    int c4[] = {1};
    CHECK_EQ_INT(maximumWealth(a4, 1, c4), 5);

    puts("1672. Richest Customer Wealth: OK");
    return 0;
}
