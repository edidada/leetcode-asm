#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int *shortestDistanceAfterQueries(int n, int **queries, int queriesSize,
                                  int *queriesColSize, int *returnSize);

int main(void)
{
    int q1[] = {2, 4};
    int q2[] = {0, 2};
    int q3[] = {0, 4};
    int *g1[] = {q1, q2, q3};
    int s1[] = {2, 2, 2};
    int n1 = 0;
    int *r1 = shortestDistanceAfterQueries(5, g1, 3, s1, &n1);
    CHECK_EQ_INT(n1, 3);
    int e1[] = {3, 2, 1};
    CHECK_INT_ARRAY(r1, e1, 3);

    int p1[] = {0, 3};
    int p2[] = {0, 2};
    int *g2[] = {p1, p2};
    int s2[] = {2, 2};
    int n2 = 0;
    int *r2 = shortestDistanceAfterQueries(4, g2, 2, s2, &n2);
    CHECK_EQ_INT(n2, 2);
    int e2[] = {1, 1};
    CHECK_INT_ARRAY(r2, e2, 2);

    int t1[] = {2, 5};
    int t2[] = {0, 2};
    int t3[] = {0, 5};
    int *g3[] = {t1, t2, t3};
    int s3[] = {2, 2, 2};
    int n3 = 0;
    int *r3 = shortestDistanceAfterQueries(6, g3, 3, s3, &n3);
    CHECK_EQ_INT(n3, 3);
    int e3[] = {3, 2, 1};
    CHECK_INT_ARRAY(r3, e3, 3);

    int u1[] = {0, 1};
    int *g4[] = {u1};
    int s4[] = {2};
    int n4 = 0;
    int *r4 = shortestDistanceAfterQueries(2, g4, 1, s4, &n4);
    CHECK_EQ_INT(n4, 1);
    CHECK_EQ_INT(r4[0], 1);

    puts("3244. Shortest Distance After Road Addition Queries II: OK");
    return 0;
}
