#include "test_util.h"

int **allCellsDistOrder(int rows, int cols, int rCenter, int cCenter,
                        int *returnSize, int **returnColumnSizes);

static void expect(int rows, int cols, int rc, int cc, const int *exp, int n)
{
    int size = 0;
    int *colsizes = NULL;
    int **got = allCellsDistOrder(rows, cols, rc, cc, &size, &colsizes);
    CHECK_EQ_INT(size, n);
    for (int i = 0; i < n; ++i) {
        CHECK_EQ_INT(colsizes[i], 2);
        CHECK_EQ_INT(got[i][0], exp[2 * i]);
        CHECK_EQ_INT(got[i][1], exp[2 * i + 1]);
    }
    free(got[0]);
    free(got);
    free(colsizes);
}

int main(void)
{
    const int e1[] = {0, 0, 0, 1};
    expect(1, 2, 0, 0, e1, 2);
    const int e2[] = {0, 1, 0, 0, 1, 1, 1, 0};
    expect(2, 2, 0, 1, e2, 4);
    const int e3[] = {1, 2, 0, 2, 1, 1, 0, 1, 1, 0, 0, 0};
    expect(2, 3, 1, 2, e3, 6);
    puts("1030. Matrix Cells in Distance Order: OK");
    return 0;
}