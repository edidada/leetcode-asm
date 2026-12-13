#include "leetcode.h"
#include "test_util.h"

int main(void)
{
    int a1[] = {1, 2}, a2[] = {-2, -1}, a3[] = {-1, 2}, a4[] = {0, 2};
    CHECK_EQ_INT(fourSumCount(a1, a2, a3, a4, 2), 2);

    int b1[] = {0}, b2[] = {0}, b3[] = {0}, b4[] = {0};
    CHECK_EQ_INT(fourSumCount(b1, b2, b3, b4, 1), 1);

    int c1[] = {1}, c2[] = {1}, c3[] = {1}, c4[] = {1};
    CHECK_EQ_INT(fourSumCount(c1, c2, c3, c4, 1), 0);

    int d1[] = {-1, -1}, d2[] = {-1, -1}, d3[] = {1, 1}, d4[] = {1, 1};
    CHECK_EQ_INT(fourSumCount(d1, d2, d3, d4, 2), 16);

    puts("454. 4Sum II: OK");
    return 0;
}
