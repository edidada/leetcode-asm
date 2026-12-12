#include "test_util.h"

int minAreaRect(int **points, int pointsSize, int *pointsColSize);

static int run(int (*pts)[2], int n)
{
    int *p[300];
    for (int i = 0; i < n; i++) p[i] = pts[i];
    int cs[1] = {2};
    return minAreaRect(p, n, cs);
}

int main(void)
{
    int a[][2] = {{1, 1}, {1, 3}, {3, 1}, {3, 3}, {2, 2}};
    CHECK_EQ_INT(run(a, 5), 4);
    int b[][2] = {{1, 1}, {1, 3}, {3, 1}, {3, 3}, {4, 1}, {4, 3}};
    CHECK_EQ_INT(run(b, 6), 2);
    int c[][2] = {{1, 1}, {1, 3}, {3, 1}, {3, 3}};
    CHECK_EQ_INT(run(c, 4), 4);
    int e[][2] = {{1, 1}, {2, 2}, {3, 3}};
    CHECK_EQ_INT(run(e, 3), 0);
    puts("939. Minimum Area Rectangle: OK");
    return 0;
}