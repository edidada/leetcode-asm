#include "test_util.h"

int *findOrder(int numCourses, int **prerequisites, int prerequisitesSize,
               int *prerequisitesColSize, int *returnSize);

static void check(int n, int **p, int pn, int expectN)
{
    int rs = -1;
    int *r = findOrder(n, p, pn, NULL, &rs);
    CHECK_EQ_INT(rs, expectN);
    if (expectN == 0) {
        return;
    }
    int seen[64] = {0};
    int pos[64] = {0};
    for (int i = 0; i < rs; i++) {
        CHECK(r[i] >= 0 && r[i] < n);
        CHECK(!seen[r[i]]);
        seen[r[i]] = 1;
        pos[r[i]] = i;
    }
    for (int i = 0; i < pn; i++) {
        CHECK(pos[p[i][1]] < pos[p[i][0]]);
    }
}

int main(void)
{
    {
        int p0[] = {1, 0};
        int *p[] = {p0};
        check(2, p, 1, 2);
    }
    {
        int p0[] = {1, 0};
        int p1[] = {2, 0};
        int p2[] = {3, 1};
        int p3[] = {3, 2};
        int *p[] = {p0, p1, p2, p3};
        check(4, p, 4, 4);
    }
    {
        int p0[] = {1, 0};
        int p1[] = {0, 1};
        int *p[] = {p0, p1};
        check(2, p, 2, 0);
    }
    {
        check(1, NULL, 0, 1);
    }

    puts("210. Course Schedule II: OK");
    return 0;
}