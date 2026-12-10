#include "test_util.h"

int findMaxValueOfEquation(int **points, int pointsSize, int *pointsColSize, int k);

int main(void)
{
    int p0[] = {1, 3}, p1[] = {2, 0}, p2[] = {5, 10}, p3[] = {6, -10};
    int *g1[] = {p0, p1, p2, p3};
    int c1[] = {2, 2, 2, 2};
    CHECK_EQ_INT(findMaxValueOfEquation(g1, 4, c1, 1), 4);

    int q0[] = {0, 0}, q1[] = {3, 0}, q2[] = {9, 2};
    int *g2[] = {q0, q1, q2};
    int c2[] = {2, 2, 2};
    CHECK_EQ_INT(findMaxValueOfEquation(g2, 3, c2, 3), 3);

    int r0[] = {0, 0}, r1[] = {1, 1}, r2[] = {2, 2};
    int *g3[] = {r0, r1, r2};
    int c3[] = {2, 2, 2};
    CHECK_EQ_INT(findMaxValueOfEquation(g3, 3, c3, 1), 4);

    int s0[] = {-19, 9}, s1[] = {-15, -19}, s2[] = {-5, -8};
    int *g4[] = {s0, s1, s2};
    int c4[] = {2, 2, 2};
    CHECK_EQ_INT(findMaxValueOfEquation(g4, 3, c4, 10), -6);

    puts("1499. Max Value of Equation: OK");
    return 0;
}
