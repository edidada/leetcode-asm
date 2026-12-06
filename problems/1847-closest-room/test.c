#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int *closestRoom(int **rooms, int roomsSize, int *roomsColSize,
                 int **queries, int queriesSize, int *queriesColSize,
                 int *returnSize);

static void check_case(int **rooms, int rn, int **queries, int qn,
                       int *expected)
{
    int rc[8] = {2, 2, 2, 2, 2, 2, 2, 2};
    int qc[8] = {2, 2, 2, 2, 2, 2, 2, 2};
    int return_size = -1;
    int *result = closestRoom(rooms, rn, rc, queries, qn, qc, &return_size);
    CHECK_EQ_INT(return_size, qn);
    CHECK_INT_ARRAY(result, expected, qn);
}

int main(void)
{
    int r1[] = {2, 2};
    int r2[] = {1, 2};
    int r3[] = {3, 2};
    int *rooms1[] = {r1, r2, r3};
    int q1[] = {3, 1};
    int q2[] = {3, 3};
    int q3[] = {5, 2};
    int *queries1[] = {q1, q2, q3};
    int e1[] = {3, -1, 3};
    check_case(rooms1, 3, queries1, 3, e1);

    int s1[] = {1, 4};
    int s2[] = {2, 3};
    int s3[] = {3, 5};
    int s4[] = {4, 1};
    int s5[] = {5, 2};
    int *rooms2[] = {s1, s2, s3, s4, s5};
    int t1[] = {2, 3};
    int t2[] = {2, 4};
    int t3[] = {2, 5};
    int *queries2[] = {t1, t2, t3};
    int e2[] = {2, 1, 3};
    check_case(rooms2, 5, queries2, 3, e2);

    int u1[] = {1, 1};
    int u2[] = {2, 1};
    int *rooms3[] = {u1, u2};
    int v1[] = {2, 1};
    int v2[] = {1, 1};
    int v3[] = {3, 1};
    int *queries3[] = {v1, v2, v3};
    int e3[] = {2, 1, 2};
    check_case(rooms3, 2, queries3, 3, e3);

    int w1[] = {10, 5};
    int *rooms4[] = {w1};
    int x1[] = {7, 6};
    int *queries4[] = {x1};
    int e4[] = {-1};
    check_case(rooms4, 1, queries4, 1, e4);

    puts("1847. Closest Room: OK");
    return 0;
}
