#include "test_util.h"

int **diagonalSort(int **mat, int matSize, int *matColSize,
                   int *returnSize, int **returnColumnSizes);

int main(void)
{
    int a[3][4] = {{3, 3, 1, 1}, {2, 2, 1, 2}, {1, 1, 1, 2}};
    int *ra[3] = {a[0], a[1], a[2]};
    int c1 = 4, n1 = 0;
    int *rcs1 = 0;
    int **o1 = diagonalSort(ra, 3, &c1, &n1, &rcs1);
    int e1[3][4] = {{1, 1, 1, 1}, {1, 2, 2, 2}, {1, 2, 3, 3}};
    for (int i = 0; i < 3; i++) CHECK_INT_ARRAY(o1[i], e1[i], 4);

    int b[3][3] = {{3, 3, 1}, {2, 2, 1}, {1, 1, 1}};
    int *rb[3] = {b[0], b[1], b[2]};
    int c2 = 3, n2 = 0;
    int *rcs2 = 0;
    int **o2 = diagonalSort(rb, 3, &c2, &n2, &rcs2);
    int e2[3][3] = {{1, 1, 1}, {1, 2, 3}, {1, 2, 3}};
    for (int i = 0; i < 3; i++) CHECK_INT_ARRAY(o2[i], e2[i], 3);
    puts("1329. Sort the Matrix Diagonally: OK");
    return 0;
}