#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int *minDifference(int *nums, int numsSize, int **queries, int queriesSize,
                   int *queriesColSize, int *returnSize);

static void check_case(int *nums, int n, int **queries, int qn, int *qcols,
                       const int *expected)
{
    int return_size = -1;
    int *result = minDifference(nums, n, queries, qn, qcols, &return_size);
    CHECK_EQ_INT(return_size, qn);
    CHECK_INT_ARRAY(result, expected, qn);
}

int main(void)
{
    int n1[] = {1, 3, 4, 2, 5};
    int q1[3][2] = {{0, 4}, {1, 3}, {2, 4}};
    int *queries1[] = {q1[0], q1[1], q1[2]};
    int c1[] = {2, 2, 2};
    int e1[] = {1, 1, 2};
    check_case(n1, 5, queries1, 3, c1, e1);

    int n2[] = {4, 5, 2, 2, 7, 10};
    int q2[4][2] = {{2, 3}, {0, 2}, {0, 5}, {3, 5}};
    int *queries2[] = {q2[0], q2[1], q2[2], q2[3]};
    int c2[] = {2, 2, 2, 2};
    int e2[] = {-1, 1, 1, 3};
    check_case(n2, 6, queries2, 4, c2, e2);

    int n3[] = {5};
    int q3[1][2] = {{0, 0}};
    int *queries3[] = {q3[0]};
    int c3[] = {2};
    int e3[] = {-1};
    check_case(n3, 1, queries3, 1, c3, e3);

    int n4[] = {1, 100};
    int q4[1][2] = {{0, 1}};
    int *queries4[] = {q4[0]};
    int c4[] = {2};
    int e4[] = {99};
    check_case(n4, 2, queries4, 1, c4, e4);

    puts("1906. Minimum Absolute Difference Queries: OK");
    return 0;
}
