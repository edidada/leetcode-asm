#include "test_util.h"

int countSquares(int **matrix, int matrixSize, int *matrixColSize);

int main(void)
{
    int a[3][4] = {{0, 1, 1, 1}, {1, 1, 1, 1}, {0, 1, 1, 1}};
    int *ra[3] = {a[0], a[1], a[2]};
    int c1 = 4;
    CHECK_EQ_INT(countSquares(ra, 3, &c1), 15);

    int b[3][3] = {{1, 0, 1}, {1, 1, 0}, {1, 1, 0}};
    int *rb[3] = {b[0], b[1], b[2]};
    int c2 = 3;
    CHECK_EQ_INT(countSquares(rb, 3, &c2), 7);

    int d[2][2] = {{1, 1}, {1, 1}};
    int *rd[2] = {d[0], d[1]};
    int c3 = 2;
    CHECK_EQ_INT(countSquares(rd, 2, &c3), 5);
    puts("1277. Count Square Submatrices with All Ones: OK");
    return 0;
}