#include "test_util.h"

int *gardenNoAdj(int n, int **paths, int pathsSize, int *pathsColSize,
                 int *returnSize);

static int check(int n, int **paths, int m)
{
    int sz = 0;
    int *c = gardenNoAdj(n, paths, m, NULL, &sz);
    if (sz != n)
        return 0;
    for (int i = 0; i < n; ++i)
        if (c[i] < 1 || c[i] > 4)
            return 0;
    for (int e = 0; e < m; ++e)
        if (c[paths[e][0] - 1] == c[paths[e][1] - 1])
            return 0;
    free(c);
    return 1;
}

int main(void)
{
    int a[3][2] = {{1, 2}, {2, 3}, {3, 1}};
    int *p1[3] = {a[0], a[1], a[2]};
    CHECK(check(3, p1, 3));

    int b[4][2] = {{1, 2}, {3, 4}, {4, 1}, {2, 3}};
    int *p2[3] = {b[0], b[1], b[2]};
    int *p2b[4] = {b[0], b[1], b[2], b[3]};
    CHECK(check(4, p2b, 4));

    int c4[3][2] = {{1, 2}, {2, 3}, {3, 4}};
    int *p3[3] = {c4[0], c4[1], c4[2]};
    CHECK(check(4, p3, 3));

    int sz = 0;
    int *r = gardenNoAdj(1, p1, 0, NULL, &sz);
    CHECK_EQ_INT(sz, 1);
    CHECK_EQ_INT(r[0], 1);
    free(r);
    (void)p2;
    puts("1042. Flower Planting With No Adjacent: OK");
    return 0;
}