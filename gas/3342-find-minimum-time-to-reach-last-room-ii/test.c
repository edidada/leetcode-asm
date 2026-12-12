#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int minTimeToReach(int **moveTime, int moveTimeSize, int *moveTimeColSize);

static void check(int **g, int rows, int cols, int expected)
{
    int col = cols;
    CHECK_EQ_INT(minTimeToReach(g, rows, &col), expected);
}

int main(void)
{
    int a0[] = {0, 4};
    int a1[] = {4, 4};
    int *g1[] = {a0, a1};
    check(g1, 2, 2, 7);

    int b0[] = {0, 0, 0};
    int b1[] = {0, 0, 0};
    int *g2[] = {b0, b1};
    check(g2, 2, 3, 4);

    int c0[] = {0, 1};
    int c1[] = {1, 2};
    int *g3[] = {c0, c1};
    check(g3, 2, 2, 4);

    int d0[] = {0, 0, 0, 0};
    int d1[] = {0, 0, 0, 0};
    int d2[] = {0, 0, 0, 0};
    int *g4[] = {d0, d1, d2};
    check(g4, 3, 4, 7);

    int e0[] = {0, 100};
    int e1[] = {100, 100};
    int *g5[] = {e0, e1};
    check(g5, 2, 2, 103);

    puts("3342. Find Minimum Time to Reach Last Room II: OK");
    return 0;
}
