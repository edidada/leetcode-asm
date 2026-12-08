#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

long long perfectPairs(int **points, int pointsSize, int *pointsColSize);

int main(void)
{
    int a0[] = {0, 1};
    int a1[] = {1, 0};
    int a2[] = {2, 0};
    int a3[] = {0, 3};
    int *g1[] = {a0, a1, a2, a3};
    int c1[] = {2, 2, 2, 2};
    CHECK_EQ_INT(perfectPairs(g1, 4, c1), 4);

    int b0[] = {0, 0};
    int b1[] = {1, 0};
    int b2[] = {2, 0};
    int b3[] = {3, 0};
    int *g2[] = {b0, b1, b2, b3};
    int c2[] = {2, 2, 2, 2};
    CHECK_EQ_INT(perfectPairs(g2, 4, c2), 2);

    int d0[] = {-3, 0};
    int d1[] = {2, 0};
    int d2[] = {-1, 0};
    int d3[] = {4, 0};
    int *g3[] = {d0, d1, d2, d3};
    int c3[] = {2, 2, 2, 2};
    CHECK_EQ_INT(perfectPairs(g3, 4, c3), 4);

    int e0[] = {1, 10};
    int e1[] = {100, 1000};
    int *g4[] = {e0, e1};
    int c4[] = {2, 2};
    CHECK_EQ_INT(perfectPairs(g4, 2, c4), 0);

    int f0[] = {5, 5};
    int f1[] = {5, 5};
    int *g5[] = {f0, f1};
    int c5[] = {2, 2};
    CHECK_EQ_INT(perfectPairs(g5, 2, c5), 1);

    puts("3649. Number of Perfect Pairs: OK");
    return 0;
}
