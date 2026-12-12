#include "test_util.h"

int maxEqualRowsAfterFlips(int **matrix, int matrixSize, int *matrixColSize);

int main(void)
{
    int a[2][3] = {{0, 1, 0}, {1, 0, 1}};
    int *p1[2] = {a[0], a[1]};
    int c3[2] = {3, 3};
    CHECK_EQ_INT(maxEqualRowsAfterFlips(p1, 2, c3), 2);

    int b[3][3] = {{0, 0, 0}, {0, 0, 1}, {1, 1, 0}};
    int *p2[3] = {b[0], b[1], b[2]};
    CHECK_EQ_INT(maxEqualRowsAfterFlips(p2, 3, c3), 2);

    int c[4][2] = {{0, 0}, {0, 0}, {1, 1}, {1, 1}};
    int *p3[4] = {c[0], c[1], c[2], c[3]};
    int c2[4] = {2, 2, 2, 2};
    CHECK_EQ_INT(maxEqualRowsAfterFlips(p3, 4, c2), 4);

    int d[1][2] = {{1, 0}};
    int *p4[1] = {d[0]};
    CHECK_EQ_INT(maxEqualRowsAfterFlips(p4, 1, c2), 1);
    puts("1072. Flip Columns For Maximum Number of Equal Rows: OK");
    return 0;
}