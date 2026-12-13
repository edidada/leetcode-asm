#include "leetcode.h"
#include "test_util.h"

int main(void)
{
    int a[] = {4, 7, 9, 3, 9};
    int d1[] = {5, 2, 3};
    CHECK_EQ_INT(maxDivScore(a, 5, d1, 3), 3);

    int b[] = {20, 14, 21, 10};
    int d2[] = {5, 7, 5};
    CHECK_EQ_INT(maxDivScore(b, 4, d2, 3), 5);

    int c[] = {12};
    int d3[] = {10, 16};
    CHECK_EQ_INT(maxDivScore(c, 1, d3, 2), 10);

    int e[] = {19, 19, 19};
    int d4[] = {7, 7};
    CHECK_EQ_INT(maxDivScore(e, 3, d4, 2), 7);

    puts("2644. Find the Maximum Divisibility Score: OK");
    return 0;
}