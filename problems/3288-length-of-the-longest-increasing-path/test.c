#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int maxPathLength(int **coordinates, int coordinatesSize,
                  int *coordinatesColSize, int k);

static void set_pt(int *p, int x, int y)
{
    p[0] = x;
    p[1] = y;
}

int main(void)
{
    int a0[2], a1[2], a2[2];
    set_pt(a0, 1, 1);
    set_pt(a1, 2, 2);
    set_pt(a2, 3, 3);
    int *g1[] = {a0, a1, a2};
    int c1[] = {2, 2, 2};
    CHECK_EQ_INT(maxPathLength(g1, 3, c1, 1), 3);

    int b0[2], b1[2], b2[2];
    set_pt(b0, 1, 1);
    set_pt(b1, 3, 3);
    set_pt(b2, 2, 2);
    int *g2[] = {b0, b1, b2};
    int c2[] = {2, 2, 2};
    CHECK_EQ_INT(maxPathLength(g2, 3, c2, 0), 3);

    int d0[2], d1[2], d2[2];
    set_pt(d0, 1, 2);
    set_pt(d1, 2, 1);
    set_pt(d2, 3, 3);
    int *g3[] = {d0, d1, d2};
    int c3[] = {2, 2, 2};
    CHECK_EQ_INT(maxPathLength(g3, 3, c3, 2), 2);

    int e0[2], e1[2], e2[2], e3[2], e4[2];
    set_pt(e0, 0, 0);
    set_pt(e1, 1, 1);
    set_pt(e2, 2, 2);
    set_pt(e3, 3, 3);
    set_pt(e4, 4, 4);
    int *g4[] = {e0, e1, e2, e3, e4};
    int c4[] = {2, 2, 2, 2, 2};
    CHECK_EQ_INT(maxPathLength(g4, 5, c4, 2), 5);

    int f0[2], f1[2], f2[2];
    set_pt(f0, 1, 1);
    set_pt(f1, 2, 2);
    set_pt(f2, 2, 3);
    int *g5[] = {f0, f1, f2};
    int c5[] = {2, 2, 2};
    CHECK_EQ_INT(maxPathLength(g5, 3, c5, 1), 2);

    int h0[2], h1[2], h2[2], h3[2];
    set_pt(h0, 1, 1);
    set_pt(h1, 2, 2);
    set_pt(h2, 2, 3);
    set_pt(h3, 3, 3);
    int *g6[] = {h0, h1, h2, h3};
    int c6[] = {2, 2, 2, 2};
    CHECK_EQ_INT(maxPathLength(g6, 4, c6, 1), 3);

    puts("3288. Length of the Longest Increasing Path: OK");
    return 0;
}
