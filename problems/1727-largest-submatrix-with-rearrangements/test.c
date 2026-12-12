#include "test_util.h"

int largestSubmatrix(int **matrix, int matrixSize, int *matrixColSize);

int main(void)
{
    int r1[3][3] = {{0, 0, 1}, {1, 1, 1}, {1, 0, 1}};
    int *m1[3] = {r1[0], r1[1], r1[2]};
    int c1 = 3;
    CHECK_EQ_INT(largestSubmatrix(m1, 3, &c1), 4);

    int r2[1][5] = {{1, 0, 1, 0, 1}};
    int *m2[1] = {r2[0]};
    int c2 = 5;
    CHECK_EQ_INT(largestSubmatrix(m2, 1, &c2), 3);

    int r3[2][3] = {{1, 1, 0}, {1, 0, 1}};
    int *m3[2] = {r3[0], r3[1]};
    int c3 = 3;
    CHECK_EQ_INT(largestSubmatrix(m3, 2, &c3), 2);

    puts("1727. Largest Submatrix With Rearrangements: OK");
    return 0;
}
