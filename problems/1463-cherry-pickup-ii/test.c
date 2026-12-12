#include "test_util.h"

int cherryPickup(int **grid, int gridSize, int *gridColSize);

int main(void)
{
    int r0[] = {3, 1, 1}, r1[] = {2, 5, 1}, r2[] = {1, 5, 5}, r3[] = {2, 1, 1};
    int *g1[] = {r0, r1, r2, r3};
    int c1[] = {3, 3, 3, 3};
    CHECK_EQ_INT(cherryPickup(g1, 4, c1), 24);

    int s0[] = {1, 0, 0, 0, 0, 0, 1}, s1[] = {2, 0, 0, 0, 0, 0, 2},
        s2[] = {3, 0, 0, 0, 0, 0, 3}, s3[] = {4, 0, 0, 0, 0, 0, 4};
    int *g2[] = {s0, s1, s2, s3};
    int c2[] = {7, 7, 7, 7};
    CHECK_EQ_INT(cherryPickup(g2, 4, c2), 20);

    int t0[] = {1, 2, 3}, t1[] = {4, 5, 6};
    int *g3[] = {t0, t1};
    int c3[] = {3, 3};
    CHECK_EQ_INT(cherryPickup(g3, 2, c3), 15);

    int u0[] = {7};
    int *g4[] = {u0};
    int c4[] = {1};
    CHECK_EQ_INT(cherryPickup(g4, 1, c4), 7);

    puts("1463. Cherry Pickup II: OK");
    return 0;
}
