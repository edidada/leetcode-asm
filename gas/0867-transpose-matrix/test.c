#include <stdbool.h>
#include "test_util.h"

int **transpose(int **matrix, int matrixSize, int *matrixColSize,
                int *returnSize, int **returnColumnSizes);

int main(void)
{
    int r0[] = {1, 2, 3}, r1[] = {4, 5, 6}, r2[] = {7, 8, 9};
    int *m[] = {r0, r1, r2};
    int mc[3] = {3, 3, 3};
    int rs = 0, *cols = 0;
    int **t = transpose(m, 3, mc, &rs, &cols);
    CHECK_EQ_INT(rs, 3);
    int exp[3][3] = {{1, 4, 7}, {2, 5, 8}, {3, 6, 9}};
    for (int i = 0; i < 3; i++)
        for (int j = 0; j < 3; j++)
            CHECK_EQ_INT(t[i][j], exp[i][j]);

    int a0[] = {1, 2, 3}, a1[] = {4, 5, 6};
    int *m2[] = {a0, a1};
    int mc2[2] = {3, 3};
    int rs2 = 0, *cols2 = 0;
    int **t2 = transpose(m2, 2, mc2, &rs2, &cols2);
    CHECK_EQ_INT(rs2, 3);
    int exp2[3][2] = {{1, 4}, {2, 5}, {3, 6}};
    for (int i = 0; i < 3; i++)
        for (int j = 0; j < 2; j++)
            CHECK_EQ_INT(t2[i][j], exp2[i][j]);

    puts("867. Transpose Matrix: OK");
    return 0;
}