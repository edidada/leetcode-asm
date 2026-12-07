#include "test_util.h"

int uniquePathsWithObstacles(int **grid, int m, int n);

int main(void)
{
    int a0[] = {0, 0, 0};
    int a1[] = {0, 1, 0};
    int a2[] = {0, 0, 0};
    int *g1[] = {a0, a1, a2};
    CHECK_EQ_INT(uniquePathsWithObstacles(g1, 3, 3), 2);

    int b0[] = {0, 1};
    int b1[] = {0, 0};
    int *g2[] = {b0, b1};
    CHECK_EQ_INT(uniquePathsWithObstacles(g2, 2, 2), 1);

    int c0[] = {1};
    int *g3[] = {c0};
    CHECK_EQ_INT(uniquePathsWithObstacles(g3, 1, 1), 0);

    int d0[] = {0};
    int *g4[] = {d0};
    CHECK_EQ_INT(uniquePathsWithObstacles(g4, 1, 1), 1);

    puts("63. Unique Paths II: OK");
    return 0;
}
