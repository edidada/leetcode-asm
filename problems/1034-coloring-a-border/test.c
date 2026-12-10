#include "test_util.h"

int **colorBorder(int **grid, int gridSize, int *gridColSize, int row, int col,
                  int color, int *returnSize, int **returnColumnSizes);

static void run(const int *flat, int rows, int cols, int row, int col, int color,
                const int *exp)
{
    int **g = malloc((size_t)rows * sizeof(int *));
    int *colsz = malloc((size_t)rows * sizeof(int));
    CHECK(g != NULL && colsz != NULL);
    for (int i = 0; i < rows; ++i) {
        g[i] = malloc((size_t)cols * sizeof(int));
        CHECK(g[i] != NULL);
        for (int j = 0; j < cols; ++j)
            g[i][j] = flat[i * cols + j];
        colsz[i] = cols;
    }
    int size = 0;
    int *outcols = NULL;
    int **got = colorBorder(g, rows, colsz, row, col, color, &size, &outcols);
    CHECK_EQ_INT(size, rows);
    for (int i = 0; i < rows; ++i) {
        CHECK_EQ_INT(outcols[i], cols);
        for (int j = 0; j < cols; ++j)
            CHECK_EQ_INT(got[i][j], exp[i * cols + j]);
    }
    free(got[0]);
    free(got);
    free(outcols);
    for (int i = 0; i < rows; ++i)
        free(g[i]);
    free(g);
    free(colsz);
}

int main(void)
{
    const int a[] = {1, 1, 1, 1, 1, 1, 1, 1, 1};
    const int ea[] = {2, 2, 2, 2, 1, 2, 2, 2, 2};
    run(a, 3, 3, 1, 1, 2, ea);

    const int b[] = {1, 2, 2, 2, 3, 2};
    const int eb[] = {1, 3, 3, 2, 3, 3};
    run(b, 2, 3, 0, 1, 3, eb);

    const int c[] = {1, 1, 1, 2};
    const int ec[] = {3, 3, 3, 2};
    run(c, 2, 2, 0, 0, 3, ec);
    puts("1034. Coloring A Border: OK");
    return 0;
}