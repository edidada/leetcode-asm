#include "test_util.h"

int numSubmatrixSumTarget(int **m, int rs, int *cs, int target);

int main(void)
{
    int a[3][3] = {{0, 1, 0}, {1, 1, 1}, {0, 1, 0}};
    int *p1[3] = {a[0], a[1], a[2]};
    int c4[3] = {3, 3, 3};
    CHECK_EQ_INT(numSubmatrixSumTarget(p1, 3, c4, 0), 4);

    int b[2][2] = {{1, -1}, {-1, 1}};
    int *p2[2] = {b[0], b[1]};
    int c2[2] = {2, 2};
    CHECK_EQ_INT(numSubmatrixSumTarget(p2, 2, c2, 0), 5);

    int c[1][1] = {{904}};
    int *p3[1] = {c[0]};
    int c1[1] = {1};
    CHECK_EQ_INT(numSubmatrixSumTarget(p3, 1, c1, 904), 1);
    puts("1074. Number of Submatrices That Sum to Target: OK");
    return 0;
}