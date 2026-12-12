#include "test_util.h"

int maxSumRangeQuery(int *nums, int numsSize, int **requests, int requestsSize, int *requestsColSize);

int main(void)
{
    int n1[] = {1, 2, 3, 4, 5};
    int r10[] = {1, 3}, r11[] = {0, 1};
    int *q1[] = {r10, r11};
    int qc1[] = {2, 2};
    CHECK_EQ_INT(maxSumRangeQuery(n1, 5, q1, 2, qc1), 19);

    int n2[] = {1, 2, 3, 4, 5, 6};
    int r20[] = {0, 0};
    int *q2[] = {r20};
    int qc2[] = {2};
    CHECK_EQ_INT(maxSumRangeQuery(n2, 6, q2, 1, qc2), 6);

    int n3[] = {1, 1, 1};
    int r30[] = {0, 2};
    int *q3[] = {r30};
    int qc3[] = {2};
    CHECK_EQ_INT(maxSumRangeQuery(n3, 3, q3, 1, qc3), 3);

    puts("1589. Maximum Sum Obtained of Any Permutation: OK");
    return 0;
}
