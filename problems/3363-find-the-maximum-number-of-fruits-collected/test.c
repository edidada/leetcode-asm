#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int maxCollectedFruits(int **fruits, int fruitsSize, int *fruitsColSize);

static int run(int **g, int n)
{
    int col = n;
    return maxCollectedFruits(g, n, &col);
}

int main(void)
{
    int a0[] = {1, 2, 3};
    int a1[] = {4, 5, 6};
    int a2[] = {7, 8, 9};
    int *g1[] = {a0, a1, a2};
    CHECK_EQ_INT(run(g1, 3), 39);

    int b0[] = {1, 1};
    int b1[] = {1, 1};
    int *g2[] = {b0, b1};
    CHECK_EQ_INT(run(g2, 2), 4);

    int c0[] = {1, 1, 1};
    int c1[] = {1, 1, 1};
    int c2[] = {1, 1, 1};
    int *g3[] = {c0, c1, c2};
    CHECK_EQ_INT(run(g3, 3), 7);

    int d0[] = {1, 1, 1, 1};
    int d1[] = {1, 1, 1, 1};
    int d2[] = {1, 1, 1, 1};
    int d3[] = {1, 1, 1, 1};
    int *g4[] = {d0, d1, d2, d3};
    CHECK_EQ_INT(run(g4, 4), 10);

    int e0[] = {5};
    int *g5[] = {e0};
    CHECK_EQ_INT(run(g5, 1), 5);

    puts("3363. Find the Maximum Number of Fruits Collected: OK");
    return 0;
}
