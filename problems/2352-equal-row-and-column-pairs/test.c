#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int equalPairs(int **grid, int gridSize, int *gridColSize);

int main(void)
{
    int g1[] = {3, 2, 1};
    int g2[] = {1, 7, 6};
    int g3[] = {2, 7, 7};
    int *grid1[] = {g1, g2, g3};
    int col1[] = {3, 3, 3};
    CHECK_EQ_INT(equalPairs(grid1, 3, col1), 1);

    int h1[] = {3, 1, 2, 2};
    int h2[] = {1, 4, 4, 5};
    int h3[] = {2, 4, 2, 2};
    int h4[] = {2, 4, 2, 2};
    int *grid2[] = {h1, h2, h3, h4};
    int col2[] = {4, 4, 4, 4};
    CHECK_EQ_INT(equalPairs(grid2, 4, col2), 3);

    int q1[] = {1, 1};
    int q2[] = {1, 1};
    int *grid3[] = {q1, q2};
    int col3[] = {2, 2};
    CHECK_EQ_INT(equalPairs(grid3, 2, col3), 4);

    int s1[] = {1, 2};
    int s2[] = {3, 4};
    int *grid4[] = {s1, s2};
    CHECK_EQ_INT(equalPairs(grid4, 2, col3), 0);

    puts("2352. Equal Row and Column Pairs: OK");
    return 0;
}
