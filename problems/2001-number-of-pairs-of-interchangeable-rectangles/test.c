#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

long long interchangeableRectangles(int **rectangles, int rectanglesSize,
                                    int *rectanglesColSize);

int main(void)
{
    int a1[] = {4, 8}, a2[] = {3, 6}, a3[] = {10, 20}, a4[] = {15, 30};
    int *r1[] = {a1, a2, a3, a4};
    int c1[] = {2, 2, 2, 2};
    CHECK_EQ_INT(interchangeableRectangles(r1, 4, c1), 6);

    int b1[] = {4, 8}, b2[] = {4, 8}, b3[] = {4, 8};
    int *r2[] = {b1, b2, b3};
    int c2[] = {2, 2, 2};
    CHECK_EQ_INT(interchangeableRectangles(r2, 3, c2), 3);

    int d1[] = {4, 8}, d2[] = {3, 6};
    int *r3[] = {d1, d2};
    int c3[] = {2, 2};
    CHECK_EQ_INT(interchangeableRectangles(r3, 2, c3), 1);

    int e1[] = {5, 7};
    int *r4[] = {e1};
    int c4[] = {2};
    CHECK_EQ_INT(interchangeableRectangles(r4, 1, c4), 0);

    puts("2001. Number of Pairs of Interchangeable Rectangles: OK");
    return 0;
}
