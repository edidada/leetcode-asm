#include "test_util.h"

int *gridIllumination(int n, int **lamps, int lampsSize, int *lampsColSize,
                      int **queries, int queriesSize, int *queriesColSize,
                      int *returnSize);

int main(void)
{
    int l1[2][2] = {{0, 0}, {4, 4}};
    int *lp1[2] = {l1[0], l1[1]};
    int q1[2][2] = {{1, 1}, {1, 0}};
    int *qp1[2] = {q1[0], q1[1]};
    int lc[2] = {2, 2}, qc[2] = {2, 2};
    int n = 0;
    int *r1 = gridIllumination(5, lp1, 2, lc, qp1, 2, qc, &n);
    CHECK_EQ_INT(n, 2);
    CHECK_EQ_INT(r1[0], 1);
    CHECK_EQ_INT(r1[1], 0);

    int q2[2][2] = {{1, 1}, {1, 1}};
    int *qp2[2] = {q2[0], q2[1]};
    int *r2 = gridIllumination(5, lp1, 2, lc, qp2, 2, qc, &n);
    CHECK_EQ_INT(n, 2);
    CHECK_EQ_INT(r2[0], 1);
    CHECK_EQ_INT(r2[1], 1);

    int l3[2][2] = {{0, 0}, {0, 4}};
    int *lp3[2] = {l3[0], l3[1]};
    int q3[3][2] = {{0, 4}, {0, 1}, {1, 4}};
    int *qp3[3] = {q3[0], q3[1], q3[2]};
    int qc3[3] = {2, 2, 2};
    int *r3 = gridIllumination(5, lp3, 2, lc, qp3, 3, qc3, &n);
    CHECK_EQ_INT(n, 3);
    CHECK_EQ_INT(r3[0], 1);
    CHECK_EQ_INT(r3[1], 1);
    CHECK_EQ_INT(r3[2], 0);

    int q4[1][2] = {{2, 2}};
    int *qp4[1] = {q4[0]};
    int *r4 = gridIllumination(5, lp1, 2, lc, qp4, 1, qc, &n);
    CHECK_EQ_INT(n, 1);
    CHECK_EQ_INT(r4[0], 1);
    puts("1001. Grid Illumination: OK");
    return 0;
}