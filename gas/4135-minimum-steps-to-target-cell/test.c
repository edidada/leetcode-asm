#include <stdbool.h>
#include <stdlib.h>
#include "test_util.h"

int minStepsToTarget(int **grid, int gridSize, int *gridColSize,
                     int *target, int targetSize);

static int big[50][50];
static int *bigrows[50];

int main(void)
{
    int r0[] = {3, 12, 0};
    int r1[] = {0, 3, 8};
    int *g1[] = {r0, r1};
    int c1[] = {3, 3};
    int t1[] = {1, 2};
    CHECK_EQ_INT(minStepsToTarget(g1, 2, c1, t1, 2), 4);

    int s0[] = {6, 12};
    int s1[] = {3, 9};
    int *g2[] = {s0, s1};
    int c2[] = {2, 2};
    int t2[] = {1, 1};
    CHECK_EQ_INT(minStepsToTarget(g2, 2, c2, t2, 2), -1);

    int u0[] = {1};
    int *g3[] = {u0};
    int c3[] = {1};
    int t3[] = {0, 0};
    CHECK_EQ_INT(minStepsToTarget(g3, 1, c3, t3, 2), 1);

    int a0[] = {15, 15, 15};
    int a1[] = {15, 15, 15};
    int a2[] = {15, 15, 15};
    int *g4[] = {a0, a1, a2};
    int c4[] = {3, 3, 3};
    int t4[] = {1, 1};
    CHECK_EQ_INT(minStepsToTarget(g4, 3, c4, t4, 2), 2);

    int t5[] = {2, 2};
    CHECK_EQ_INT(minStepsToTarget(g4, 3, c4, t5, 2), 1);

    for (int i = 0; i < 50; i++) {
        for (int j = 0; j < 50; j++) {
            big[i][j] = 15;
        }
        bigrows[i] = big[i];
    }
    int c6[50];
    for (int i = 0; i < 50; i++) {
        c6[i] = 50;
    }
    int t6[] = {25, 25};
    CHECK_EQ_INT(minStepsToTarget(bigrows, 50, c6, t6, 2), 25);

    int t7[] = {0, 0};
    CHECK_EQ_INT(minStepsToTarget(bigrows, 50, c6, t7, 2), 1);

    puts("4135. Minimum Steps to Target Cell: OK");
    return 0;
}

