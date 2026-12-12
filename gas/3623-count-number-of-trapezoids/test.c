#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int countTrapezoids(int **points, int pointsSize, int *pointsColSize);

int main(void)
{
    int a0[] = {1, 0};
    int a1[] = {2, 0};
    int a2[] = {3, 0};
    int a3[] = {2, 2};
    int a4[] = {3, 2};
    int *g1[] = {a0, a1, a2, a3, a4};
    int c1[] = {2, 2, 2, 2, 2};
    CHECK_EQ_INT(countTrapezoids(g1, 5, c1), 3);

    int b0[] = {0, 0};
    int b1[] = {1, 0};
    int b2[] = {0, 1};
    int b3[] = {2, 1};
    int *g2[] = {b0, b1, b2, b3};
    int c2[] = {2, 2, 2, 2};
    CHECK_EQ_INT(countTrapezoids(g2, 4, c2), 1);

    int d0[] = {0, 0};
    int d1[] = {1, 0};
    int d2[] = {2, 0};
    int d3[] = {3, 0};
    int *g3[] = {d0, d1, d2, d3};
    int c3[] = {2, 2, 2, 2};
    CHECK_EQ_INT(countTrapezoids(g3, 4, c3), 0);

    int e0[] = {0, 0};
    int e1[] = {1, 0};
    int e2[] = {0, 5};
    int e3[] = {1, 5};
    int *g4[] = {e0, e1, e2, e3};
    int c4[] = {2, 2, 2, 2};
    CHECK_EQ_INT(countTrapezoids(g4, 4, c4), 1);

    puts("3623. Count Number of Trapezoids I: OK");
    return 0;
}
