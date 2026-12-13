#include "leetcode.h"
#include "test_util.h"

int sumSubseqWidths(int *nums, int numsSize);

int main(void)
{
    int a1[] = {2, 1, 3};
    CHECK_EQ_INT(sumSubseqWidths(a1, 3), 6);
    int a2[] = {2, 3, 4};
    CHECK_EQ_INT(sumSubseqWidths(a2, 3), 6);
    int a3[] = {1, 1};
    CHECK_EQ_INT(sumSubseqWidths(a3, 2), 0);
    int a4[] = {1, 2, 3, 4, 5};
    CHECK_EQ_INT(sumSubseqWidths(a4, 5), 72);
    int a5[] = {5};
    CHECK_EQ_INT(sumSubseqWidths(a5, 1), 0);
    puts("891. Sum of Subsequence Widths: OK");
    return 0;
}