#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int *resultsArray(int **queries, int queriesSize, int *queriesColSize,
                  int k, int *returnSize);

int main(void)
{
    int q0[] = {1, 2};
    int q1[] = {3, 4};
    int q2[] = {2, 3};
    int *queries[] = {q0, q1, q2};
    int cols[] = {2, 2, 2};
    int count = 3;

    int rs;
    int *r = resultsArray(queries, 3, cols, 2, &rs);
    CHECK_EQ_INT(rs, 3);
    int e1[] = {-1, 25, 13};
    CHECK_INT_ARRAY(r, e1, 3);

    r = resultsArray(queries, 3, cols, 1, &rs);
    CHECK_EQ_INT(rs, 3);
    int e2[] = {5, 5, 5};
    CHECK_INT_ARRAY(r, e2, 3);

    int a0[] = {1, 0};
    int a1[] = {-1, 0};
    int a2[] = {0, 1};
    int a3[] = {0, -1};
    int *qpts2[] = {a0, a1, a2, a3};
    int c2[] = {2, 2, 2, 2};
    r = resultsArray(qpts2, 4, c2, 2, &count);
    CHECK_EQ_INT(count, 4);
    int e3[] = {-1, 1, 1, 1};
    CHECK_INT_ARRAY(r, e3, 4);

    int b0[] = {3, 4};
    int b1[] = {0, 0};
    int *q3[] = {b0, b1};
    int c3[] = {2, 2};
    r = resultsArray(q3, 2, c3, 1, &count);
    CHECK_EQ_INT(count, 2);
    int e4[] = {25, 0};
    CHECK_INT_ARRAY(r, e4, 2);

    int d0[] = {1, 1};
    int d1[] = {2, 2};
    int *q4[] = {d0, d1};
    int c4[] = {2, 2};
    r = resultsArray(q4, 2, c4, 3, &count);
    CHECK_EQ_INT(count, 2);
    int e5[] = {-1, -1};
    CHECK_INT_ARRAY(r, e5, 2);

    puts("3275. K-th Nearest Obstacle Queries: OK");
    return 0;
}
