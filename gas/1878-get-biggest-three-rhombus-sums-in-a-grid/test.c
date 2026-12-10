#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int *getBiggestThree(int **grid, int gridSize, int *gridColSize,
                     int *returnSize);

static void check_case(int **grid, int gridSize, int *col_sizes,
                       const int *expected, int expected_n)
{
    int return_size = -1;
    int *result = getBiggestThree(grid, gridSize, col_sizes, &return_size);
    CHECK_EQ_INT(return_size, expected_n);
    CHECK_INT_ARRAY(result, expected, expected_n);
}

int main(void)
{
    int g1[3][3] = {{1, 2, 3}, {4, 5, 6}, {7, 8, 9}};
    int *grid1[] = {g1[0], g1[1], g1[2]};
    int c1[] = {3, 3, 3};
    int e1[] = {20, 9, 8};
    check_case(grid1, 3, c1, e1, 3);

    int g2[1][1] = {{1}};
    int *grid2[] = {g2[0]};
    int c2[] = {1};
    int e2[] = {1};
    check_case(grid2, 1, c2, e2, 1);

    int g3[1][3] = {{1, 2, 3}};
    int *grid3[] = {g3[0]};
    int c3[] = {3};
    int e3[] = {3, 2, 1};
    check_case(grid3, 1, c3, e3, 3);

    int g4[3][3] = {{7, 7, 7}, {7, 7, 7}, {7, 7, 7}};
    int *grid4[] = {g4[0], g4[1], g4[2]};
    int c4[] = {3, 3, 3};
    int e4[] = {28, 7};
    check_case(grid4, 3, c4, e4, 2);

    puts("1878. Get Biggest Three Rhombus Sums in a Grid: OK");
    return 0;
}
