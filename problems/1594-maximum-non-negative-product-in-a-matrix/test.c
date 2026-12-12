#include "test_util.h"

int maxProductPath(int **grid, int gridSize, int *gridColSize);

int main(void)
{
    int a0[] = {-1, -2, -3}, a1[] = {-2, -3, -3}, a2[] = {-3, -3, -3};
    int *g1[] = {a0, a1, a2};
    int c1[] = {3, 3, 3};
    CHECK_EQ_INT(maxProductPath(g1, 3, c1), -1);

    int b0[] = {1, -2, 1}, b1[] = {1, -2, 1}, b2[] = {3, -4, 1};
    int *g2[] = {b0, b1, b2};
    int c2[] = {3, 3, 3};
    CHECK_EQ_INT(maxProductPath(g2, 3, c2), 8);

    int d0[] = {1, 3}, d1[] = {0, -4};
    int *g3[] = {d0, d1};
    int c3[] = {2, 2};
    CHECK_EQ_INT(maxProductPath(g3, 2, c3), 0);

    int e0[] = {1, 4, 4, 0}, e1[] = {-2, 0, 0, 1}, e2[] = {1, -1, 1, 1};
    int *g4[] = {e0, e1, e2};
    int c4[] = {4, 4, 4};
    CHECK_EQ_INT(maxProductPath(g4, 3, c4), 2);

    puts("1594. Maximum Non Negative Product in a Matrix: OK");
    return 0;
}
