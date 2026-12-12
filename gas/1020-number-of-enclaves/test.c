#include "test_util.h"

int numEnclaves(int **grid, int gridSize, int *gridColSize);

static int g1[4][4];
static int g2[4][4];

int main(void)
{
    int r0[4] = {0, 0, 0, 0}, r1[4] = {1, 0, 1, 0}, r2[4] = {0, 1, 1, 0}, r3[4] = {0, 0, 0, 0};
    int *p1[4] = {r0, r1, r2, r3};
    int c[1] = {4};
    (void)g1; (void)g2;
    CHECK_EQ_INT(numEnclaves(p1, 4, c), 3);

    int s0[4] = {0, 1, 1, 0}, s1[4] = {0, 0, 1, 0}, s2[4] = {0, 0, 1, 0}, s3[4] = {0, 0, 0, 0};
    int *p2[4] = {s0, s1, s2, s3};
    CHECK_EQ_INT(numEnclaves(p2, 4, c), 0);

    int t0[3] = {0, 0, 0}, t1[3] = {0, 1, 0}, t2[3] = {0, 0, 0};
    int *p3[3] = {t0, t1, t2};
    int c3[1] = {3};
    CHECK_EQ_INT(numEnclaves(p3, 3, c3), 1);
    puts("1020. Number of Enclaves: OK");
    return 0;
}