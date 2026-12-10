#include "test_util.h"

int numSubmat(int **mat, int matSize, int *matColSize);

int main(void)
{
    int r0[] = {1, 0, 1}, r1[] = {1, 1, 0}, r2[] = {1, 1, 0};
    int *g1[] = {r0, r1, r2};
    int c1[] = {3, 3, 3};
    CHECK_EQ_INT(numSubmat(g1, 3, c1), 13);

    int s0[] = {0, 1, 1, 0}, s1[] = {0, 1, 1, 1}, s2[] = {1, 1, 1, 0};
    int *g2[] = {s0, s1, s2};
    int c2[] = {4, 4, 4};
    CHECK_EQ_INT(numSubmat(g2, 3, c2), 24);

    int t0[] = {1, 1, 1, 1, 1, 1};
    int *g3[] = {t0};
    int c3[] = {6};
    CHECK_EQ_INT(numSubmat(g3, 1, c3), 21);

    int u0[] = {0, 0};
    int *g4[] = {u0};
    int c4[] = {2};
    CHECK_EQ_INT(numSubmat(g4, 1, c4), 0);

    puts("1504. Count Submatrices With All Ones: OK");
    return 0;
}
