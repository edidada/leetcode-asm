#include <stdbool.h>
#include <stdint.h>

#include "test_util.h"

int *findBall(int **grid, int gridSize, int *gridColSize, int *returnSize);

static void check_case(int **grid, int rows, int cols, int *expected)
{
    int col_sizes[64];
    for (int i = 0; i < rows; ++i)
        col_sizes[i] = cols;

    int return_size = -1;
    int *result = findBall(grid, rows, col_sizes, &return_size);
    CHECK_EQ_INT(return_size, cols);
    CHECK_INT_ARRAY(result, expected, cols);
}

int main(void)
{
    int r1[] = {1, 1, 1, -1, -1};
    int r2[] = {1, 1, 1, -1, -1};
    int r3[] = {-1, -1, -1, 1, 1};
    int r4[] = {1, 1, 1, 1, -1};
    int r5[] = {-1, -1, -1, -1, -1};
    int *g1[] = {r1, r2, r3, r4, r5};
    int e1[] = {1, -1, -1, -1, -1};
    check_case(g1, 5, 5, e1);

    int s1[] = {-1};
    int *g2[] = {s1};
    int e2[] = {-1};
    check_case(g2, 1, 1, e2);

    int q1[] = {1, 1, 1, 1, 1, 1};
    int q2[] = {-1, -1, -1, -1, -1, -1};
    int q3[] = {1, 1, 1, 1, 1, 1};
    int q4[] = {-1, -1, -1, -1, -1, -1};
    int *g3[] = {q1, q2, q3, q4};
    int e3[] = {0, 1, 2, 3, 4, -1};
    check_case(g3, 4, 6, e3);

    puts("1706. Where Will the Ball Fall: OK");
    return 0;
}
