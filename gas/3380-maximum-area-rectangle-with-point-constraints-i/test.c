#include <stdbool.h>
#include <stdint.h>

#include "test_util.h"

int maxRectangleArea(int **points, int pointsSize, int *pointsColSize);

int main(void)
{
    int a0[] = {1, 1}, a1[] = {1, 3}, a2[] = {3, 1}, a3[] = {3, 3};
    int *g1[] = {a0, a1, a2, a3};
    int c1[] = {2, 2, 2, 2};
    CHECK_EQ_INT(maxRectangleArea(g1, 4, c1), 4);

    int b4[] = {2, 2};
    int *g2[] = {a0, a1, a2, a3, b4};
    int c2[] = {2, 2, 2, 2, 2};
    CHECK_EQ_INT(maxRectangleArea(g2, 5, c2), -1);

    int d0[] = {1, 1}, d1[] = {1, 2}, d2[] = {2, 1}, d3[] = {2, 2};
    int *g3[] = {d0, d1, d2, d3};
    int c3[] = {2, 2, 2, 2};
    CHECK_EQ_INT(maxRectangleArea(g3, 4, c3), 1);

    int e0[] = {1, 5}, e1[] = {5, 1}, e2[] = {1, 1}, e3[] = {5, 5};
    int *g4[] = {e0, e1, e2, e3};
    int c4[] = {2, 2, 2, 2};
    CHECK_EQ_INT(maxRectangleArea(g4, 4, c4), 16);

    int f0[] = {1, 1}, f1[] = {1, 2}, f2[] = {2, 1};
    int *g5[] = {f0, f1, f2};
    int c5[] = {2, 2, 2};
    CHECK_EQ_INT(maxRectangleArea(g5, 3, c5), -1);

    int h0[] = {1, 1}, h1[] = {1, 3}, h2[] = {1, 5};
    int h3[] = {3, 1}, h4[] = {3, 3}, h5[] = {3, 5};
    int *g6[] = {h0, h1, h2, h3, h4, h5};
    int c6[] = {2, 2, 2, 2, 2, 2};
    CHECK_EQ_INT(maxRectangleArea(g6, 6, c6), 4);

    puts("3380. Maximum Area Rectangle With Point Constraints I: OK");
    return 0;
}
