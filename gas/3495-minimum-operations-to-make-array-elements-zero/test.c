#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

long long minOperations(int **queries, int queriesSize, int *queriesColSize);

int main(void)
{
    int q0[] = {1, 2};
    int q1[] = {2, 4};
    int q2[] = {1, 7};
    int *g1[] = {q0, q1, q2};
    int c1[] = {2, 2, 2};
    CHECK_EQ_INT(minOperations(g1, 3, c1), 9);

    int r0[] = {16, 16};
    int r1[] = {1, 16};
    int *g2[] = {r0, r1};
    int c2[] = {2, 2};
    CHECK_EQ_INT(minOperations(g2, 2, c2), 18);

    int s0[] = {4, 4};
    int *g3[] = {s0};
    int c3[] = {2};
    CHECK_EQ_INT(minOperations(g3, 1, c3), 2);

    int t0[] = {1, 1};
    int *g4[] = {t0};
    int c4[] = {2};
    CHECK_EQ_INT(minOperations(g4, 1, c4), 1);

    puts("3495. Minimum Operations to Make Array Elements Zero: OK");
    return 0;
}
