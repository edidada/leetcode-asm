#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int *elementInNums(int *nums, int numsSize, int **queries, int queriesSize,
                   int *queriesColSize, int *returnSize);

static void check_case(int *nums, int n, int **queries, int qn,
                       int *expected)
{
    int col[] = {2, 2, 2, 2, 2, 2};
    int return_size = -1;
    int *result = elementInNums(nums, n, queries, qn, col, &return_size);
    CHECK_EQ_INT(return_size, qn);
    CHECK_INT_ARRAY(result, expected, qn);
}

int main(void)
{
    int nums1[] = {0, 1, 2};
    int q1a[] = {0, 2};
    int q1b[] = {2, 0};
    int q1c[] = {3, 2};
    int q1d[] = {5, 0};
    int *queries1[] = {q1a, q1b, q1c, q1d};
    int e1[] = {2, 2, -1, 0};
    check_case(nums1, 3, queries1, 4, e1);

    int nums2[] = {1, 2, 3, 4};
    int q2a[] = {4, 0};
    int q2b[] = {5, 0};
    int q2c[] = {6, 3};
    int q2d[] = {8, 2};
    int q2e[] = {9, 2};
    int q2f[] = {1, 3};
    int *queries2[] = {q2a, q2b, q2c, q2d, q2e, q2f};
    int e2[] = {-1, 1, -1, 3, 4, -1};
    check_case(nums2, 4, queries2, 6, e2);

    puts("2113. Elements in Array After Removing and Replacing Elements: OK");
    return 0;
}
