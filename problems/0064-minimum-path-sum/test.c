#include "test_util.h"

int minPathSum(int **grid, int m, int n);

int main(void)
{
    int r0[] = {1, 3, 1};
    int r1[] = {1, 5, 1};
    int r2[] = {4, 2, 1};
    int *g1[] = {r0, r1, r2};
    CHECK_EQ_INT(minPathSum(g1, 3, 3), 7);

    int s0[] = {1, 2, 3};
    int s1[] = {4, 5, 6};
    int *g2[] = {s0, s1};
    CHECK_EQ_INT(minPathSum(g2, 2, 3), 12);

    int t0[] = {5};
    int *g3[] = {t0};
    CHECK_EQ_INT(minPathSum(g3, 1, 1), 5);

    puts("64. Minimum Path Sum: OK");
    return 0;
}
