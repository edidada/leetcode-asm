#include <stdbool.h>
#include <stdint.h>

#include "test_util.h"

long long maxSum(int **grid, int gridSize, int *gridColSize,
                 int *limits, int limitsSize, int k);

static long long run(int rows, int cols, int *flat, int *limits, int k)
{
    int *rowsPtr[8];
    int sizes[8];
    for (int r = 0; r < rows; ++r) {
        rowsPtr[r] = flat + r * cols;
        sizes[r] = cols;
    }
    return maxSum(rowsPtr, rows, sizes, limits, rows, k);
}

int main(void)
{
    int g1[] = {1, 2, 3, 4};
    int l1[] = {1, 2};
    CHECK_EQ_INT(run(2, 2, g1, l1, 2), 7);

    int g2[] = {5, 3, 7, 8, 2, 6};
    int l2[] = {2, 2};
    CHECK_EQ_INT(run(2, 3, g2, l2, 3), 21);

    int g3[] = {1, 1, 1, 1, 1, 1};
    int l3[] = {2, 1};
    CHECK_EQ_INT(run(2, 3, g3, l3, 3), 3);

    int g4[] = {10, 9, 8, 7, 6, 5};
    int l4[] = {1, 1};
    CHECK_EQ_INT(run(2, 3, g4, l4, 2), 17);

    int g5[] = {1, 100};
    int l5[] = {1};
    CHECK_EQ_INT(run(1, 2, g5, l5, 1), 100);

    int g6[] = {1, 2, 3, 4};
    int l6[] = {0, 0};
    CHECK_EQ_INT(run(2, 2, g6, l6, 0), 0);

    puts("3462. Maximum Sum With at Most K Elements: OK");
    return 0;
}
