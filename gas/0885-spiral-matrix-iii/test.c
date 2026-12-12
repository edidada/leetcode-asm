#include "test_util.h"

int **spiralMatrixIII(int rows, int cols, int rStart, int cStart, int *returnSize, int **returnColumnSizes);

int main(void)
{
    int n = 0;
    int *cs = NULL;
    int **res = spiralMatrixIII(1, 4, 0, 0, &n, &cs);
    int exp0[4][2] = {{0,0},{0,1},{0,2},{0,3}};
    CHECK_EQ_INT(n, 4);
    for (int i = 0; i < 4; i++) {
        CHECK_EQ_INT(res[i][0], exp0[i][0]);
        CHECK_EQ_INT(res[i][1], exp0[i][1]);
    }
    int **r2 = spiralMatrixIII(5, 6, 1, 4, &n, &cs);
    int exp2[4][2] = {{1,4},{1,5},{2,5},{2,4}};
    CHECK_EQ_INT(n, 30);
    for (int i = 0; i < 4; i++) {
        CHECK_EQ_INT(r2[i][0], exp2[i][0]);
        CHECK_EQ_INT(r2[i][1], exp2[i][1]);
    }
    puts("885. Spiral Matrix III: OK");
    return 0;
}