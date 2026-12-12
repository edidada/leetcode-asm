#include "test_util.h"

int **matrixBlockSum(int **mat, int matSize, int *matColSize, int k,
                     int *returnSize, int **returnColumnSizes);

int main(void)
{
    int a[3][3] = {{1, 2, 3}, {4, 5, 6}, {7, 8, 9}};
    int *ra[3] = {a[0], a[1], a[2]};
    int c1 = 3, n1 = 0;
    int *rcs1 = 0;
    int **o1 = matrixBlockSum(ra, 3, &c1, 1, &n1, &rcs1);
    int e1[3][3] = {{12, 21, 16}, {27, 45, 33}, {24, 39, 28}};
    for (int i = 0; i < 3; i++) CHECK_INT_ARRAY(o1[i], e1[i], 3);

    int b[3][3] = {{1, 2, 3}, {4, 5, 6}, {7, 8, 9}};
    int *rb[3] = {b[0], b[1], b[2]};
    int c2 = 3, n2 = 0;
    int *rcs2 = 0;
    int **o2 = matrixBlockSum(rb, 3, &c2, 2, &n2, &rcs2);
    int e2[3][3] = {{45, 45, 45}, {45, 45, 45}, {45, 45, 45}};
    for (int i = 0; i < 3; i++) CHECK_INT_ARRAY(o2[i], e2[i], 3);
    puts("1314. Matrix Block Sum: OK");
    return 0;
}