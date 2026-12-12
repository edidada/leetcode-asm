#include "test_util.h"

int *xorQueries(int *arr, int arrSize, int **queries, int queriesSize,
                int *queriesColSize, int *returnSize);

int main(void)
{
    int a[] = {1, 3, 4, 8};
    int q1[4][2] = {{0, 1}, {1, 2}, {0, 3}, {3, 3}};
    int *rq1[4] = {q1[0], q1[1], q1[2], q1[3]};
    int qc1 = 2, n1 = 0;
    int *o1 = xorQueries(a, 4, rq1, 4, &qc1, &n1);
    CHECK_EQ_INT(n1, 4);
    int e1[] = {2, 7, 14, 8};
    CHECK_INT_ARRAY(o1, e1, 4);

    int b[] = {4, 8, 2, 10};
    int q2[4][2] = {{2, 3}, {1, 3}, {0, 0}, {0, 3}};
    int *rq2[4] = {q2[0], q2[1], q2[2], q2[3]};
    int qc2 = 2, n2 = 0;
    int *o2 = xorQueries(b, 4, rq2, 4, &qc2, &n2);
    int e2[] = {8, 0, 4, 4};
    CHECK_INT_ARRAY(o2, e2, 4);
    puts("1310. XOR Queries of a Subarray: OK");
    return 0;
}