#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

bool *pathQueries(int n, int **edges, int edgesSize, int *edgesColSize,
                  int **queries, int queriesSize, int *queriesColSize,
                  int *returnSize);

int main(void)
{
    int e0[] = {0, 1, 1};
    int e1[] = {1, 2, 2};
    int e2[] = {2, 3, 3};
    int e3[] = {3, 4, 4};
    int *edges[] = {e0, e1, e2, e3};
    int ecs[] = {3, 3, 3, 3};

    int q0[] = {0, 4, 2};
    int q1[] = {0, 2, 2};
    int q2[] = {2, 4, 4};
    int q3[] = {0, 4, 3};
    int q4[] = {3, 3, 0};
    int q5[] = {0, 4, 4};
    int *qs[] = {q0, q1, q2, q3, q4, q5};
    int qcs[] = {3, 3, 3, 3, 3, 3};

    int n = 0;
    bool *r = pathQueries(5, edges, 4, ecs, qs, 6, qcs, &n);
    CHECK_EQ_INT(n, 6);
    CHECK(!r[0]);
    CHECK(r[1]);
    CHECK(r[2]);
    CHECK(!r[3]);
    CHECK(r[4]);
    CHECK(r[5]);

    int f0[] = {0, 1};
    int f1[] = {1, 2};
    int *edges2[] = {f0, f1};
    int ecs2[] = {2, 2};

    int p0[] = {0, 2};
    int p1[] = {2, 3};
    int p2[] = {0, 0};
    int *qs2[] = {p0, p1, p2};
    int qcs2[] = {2, 2, 2};

    r = pathQueries(4, edges2, 2, ecs2, qs2, 3, qcs2, &n);
    CHECK_EQ_INT(n, 3);
    CHECK(r[0]);
    CHECK(!r[1]);
    CHECK(r[2]);

    puts("3532. Path Existence Queries in a Graph I: OK");
    return 0;
}
