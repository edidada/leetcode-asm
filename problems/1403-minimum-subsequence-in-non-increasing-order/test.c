#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int *minSubsequence(int *nums, int numsSize, int *returnSize);

int main(void)
{
    int size1 = 0;
    int a1[] = {4, 3, 10, 9, 8};
    int *r1 = minSubsequence(a1, 5, &size1);
    int e1[] = {10, 9};
    CHECK_EQ_INT(size1, 2);
    CHECK_INT_ARRAY(r1, e1, 2);

    int size2 = 0;
    int a2[] = {4, 4, 7, 6, 7};
    int *r2 = minSubsequence(a2, 5, &size2);
    int e2[] = {7, 7, 6};
    CHECK_EQ_INT(size2, 3);
    CHECK_INT_ARRAY(r2, e2, 3);

    int size3 = 0;
    int a3[] = {6};
    int *r3 = minSubsequence(a3, 1, &size3);
    int e3[] = {6};
    CHECK_EQ_INT(size3, 1);
    CHECK_INT_ARRAY(r3, e3, 1);

    int size4 = 0;
    int a4[] = {1, 2, 3, 4, 5};
    int *r4 = minSubsequence(a4, 5, &size4);
    int e4[] = {5, 4};
    CHECK_EQ_INT(size4, 2);
    CHECK_INT_ARRAY(r4, e4, 2);

    int size5 = 0;
    int a5[] = {10, 2, 2};
    int *r5 = minSubsequence(a5, 3, &size5);
    int e5[] = {10};
    CHECK_EQ_INT(size5, 1);
    CHECK_INT_ARRAY(r5, e5, 1);

    puts("1403. Minimum Subsequence in Non-Increasing Order: OK");
    return 0;
}
