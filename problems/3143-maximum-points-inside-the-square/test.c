#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int maxPointsInsideSquare(int **points, int pointsSize, int *pointsColSize,
                          char *s);

int main(void)
{
    int a0[] = {2, 2};
    int a1[] = {-1, -2};
    int a2[] = {-4, 4};
    int a3[] = {-3, 1};
    int a4[] = {3, -3};
    int *p1[] = {a0, a1, a2, a3, a4};
    int c1[] = {2, 2, 2, 2, 2};
    CHECK_EQ_INT(maxPointsInsideSquare(p1, 5, c1, "abdca"), 2);

    int b0[] = {1, 1};
    int b1[] = {-1, 1};
    int b2[] = {2, 2};
    int *p2[] = {b0, b1, b2};
    int c2[] = {2, 2, 2};
    CHECK_EQ_INT(maxPointsInsideSquare(p2, 3, c2, "aba"), 2);

    int d0[] = {0, 0};
    int *p3[] = {d0};
    int c3[] = {2};
    CHECK_EQ_INT(maxPointsInsideSquare(p3, 1, c3, "z"), 1);

    puts("3143. Maximum Points Inside the Square: OK");
    return 0;
}
