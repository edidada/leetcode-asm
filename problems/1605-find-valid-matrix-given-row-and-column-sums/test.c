#include "test_util.h"

int **restoreMatrix(int *rowSum, int rowSumSize, int *colSum, int colSumSize, int *returnSize, int **returnColumnSizes);

int main(void)
{
    int r1[] = {3, 8}, c1[] = {4, 7};
    int sz = 0, *cs = NULL;
    int **g1 = restoreMatrix(r1, 2, c1, 2, &sz, &cs);
    CHECK_EQ_INT(sz, 2);
    int e1[2][2] = {{3, 0}, {1, 7}};
    for (int i = 0; i < 2; i++)
        for (int j = 0; j < 2; j++)
            CHECK_EQ_INT(g1[i][j], e1[i][j]);
    CHECK_EQ_INT(cs[0], 2);

    int r2[] = {5, 7, 10}, c2[] = {8, 6, 8};
    int **g2 = restoreMatrix(r2, 3, c2, 3, &sz, &cs);
    int e2[3][3] = {{5, 0, 0}, {3, 4, 0}, {0, 2, 8}};
    for (int i = 0; i < 3; i++)
        for (int j = 0; j < 3; j++)
            CHECK_EQ_INT(g2[i][j], e2[i][j]);

    puts("1605. Find Valid Matrix Given Row and Column Sums: OK");
    return 0;
}
