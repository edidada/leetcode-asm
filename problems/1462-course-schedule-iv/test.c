#include <stdbool.h>
#include "test_util.h"

#define ARRAY_BOOL(a) a

bool *checkIfPrerequisite(int numCourses, int **prerequisites, int prerequisitesSize,
                          int *prerequisitesColSize, int **queries, int queriesSize,
                          int *queriesColSize, int *returnSize);

int main(void)
{
    int p0[] = {1, 0};
    int *p1[] = {p0};
    int pc1[] = {2};
    int q0[] = {0, 1}, q1[] = {1, 0};
    int *qs1[] = {q0, q1};
    int qc1[] = {2, 2};
    int sz = 0;
    bool *r1 = checkIfPrerequisite(2, p1, 1, pc1, qs1, 2, qc1, &sz);
    CHECK_EQ_INT(sz, 2);
    CHECK_EQ_INT(r1[0], 0);
    CHECK_EQ_INT(r1[1], 1);

    int r0[] = {1, 2}, r1v[] = {1, 0}, r2[] = {2, 0};
    int *p2[] = {r0, r1v, r2};
    int pc2[] = {2, 2, 2};
    int s0[] = {1, 0}, s1[] = {2, 0};
    int *qs2[] = {s0, s1};
    int qc2[] = {2, 2};
    bool *r2o = checkIfPrerequisite(3, p2, 3, pc2, qs2, 2, qc2, &sz);
    CHECK_EQ_INT(sz, 2);
    CHECK_EQ_INT(r2o[0], 1);
    CHECK_EQ_INT(r2o[1], 1);

    int t0[] = {1, 2}, t1[] = {1, 0}, t2[] = {2, 0};
    int *p3[] = {t0, t1, t2};
    int pc3[] = {2, 2, 2};
    int u0[] = {1, 0}, u1[] = {2, 0};
    int *qs3[] = {u0, u1};
    int qc3[] = {2, 2};
    bool *r3 = checkIfPrerequisite(3, p3, 3, pc3, qs3, 2, qc3, &sz);
    CHECK_EQ_INT(r3[0], 1);
    CHECK_EQ_INT(r3[1], 1);

    int v0[] = {0, 1};
    int *p4[] = {v0};
    int pc4[] = {2};
    int w0[] = {1, 0};
    int *qs4[] = {w0};
    int qc4[] = {2};
    bool *r4 = checkIfPrerequisite(2, p4, 1, pc4, qs4, 1, qc4, &sz);
    CHECK_EQ_INT(r4[0], 0);

    puts("1462. Course Schedule IV: OK");
    return 0;
}
