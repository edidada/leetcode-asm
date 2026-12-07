#include "test_util.h"

int searchMatrix(int **matrix, int m, int n, int target);

int main(void)
{
    int r0[] = {1, 3, 5, 7};
    int r1[] = {10, 11, 16, 20};
    int r2[] = {23, 30, 34, 60};
    int *g[] = {r0, r1, r2};
    CHECK_EQ_INT(searchMatrix(g, 3, 4, 3), 1);
    CHECK_EQ_INT(searchMatrix(g, 3, 4, 13), 0);
    CHECK_EQ_INT(searchMatrix(g, 3, 4, 60), 1);
    CHECK_EQ_INT(searchMatrix(g, 3, 4, 0), 0);

    int s0[] = {1};
    int *g2[] = {s0};
    CHECK_EQ_INT(searchMatrix(g2, 1, 1, 1), 1);

    puts("74. Search a 2D Matrix: OK");
    return 0;
}
