#include "test_util.h"

int maxWidthOfVerticalArea(int **points, int pointsSize, int *pointsColSize);

int main(void)
{
    int a0[] = {8, 7}, a1[] = {9, 9}, a2[] = {7, 4}, a3[] = {9, 7};
    int *p1[] = {a0, a1, a2, a3};
    int c1[] = {2, 2, 2, 2};
    CHECK_EQ_INT(maxWidthOfVerticalArea(p1, 4, c1), 1);

    int b0[] = {3, 1}, b1[] = {9, 0}, b2[] = {1, 0}, b3[] = {1, 4}, b4[] = {5, 3}, b5[] = {8, 8};
    int *p2[] = {b0, b1, b2, b3, b4, b5};
    int c2[] = {2, 2, 2, 2, 2, 2};
    CHECK_EQ_INT(maxWidthOfVerticalArea(p2, 6, c2), 3);

    int d0[] = {0, 0}, d1[] = {5, 0}, d2[] = {12, 0};
    int *p3[] = {d0, d1, d2};
    int c3[] = {2, 2, 2};
    CHECK_EQ_INT(maxWidthOfVerticalArea(p3, 3, c3), 7);

    puts("1637. Widest Vertical Area Between Two Points Containing No Points: OK");
    return 0;
}
