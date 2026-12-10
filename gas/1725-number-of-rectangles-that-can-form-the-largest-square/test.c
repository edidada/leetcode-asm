#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int countGoodRectangles(int **rectangles, int rectanglesSize,
                        int *rectanglesColSize);

static void check_case(int **rects, int n, int expected)
{
    int col_size[8] = {2, 2, 2, 2, 2, 2, 2, 2};
    CHECK_EQ_INT(countGoodRectangles(rects, n, col_size), expected);
}

int main(void)
{
    int a1[] = {5, 8};
    int a2[] = {3, 9};
    int a3[] = {5, 12};
    int a4[] = {16, 5};
    int *m1[] = {a1, a2, a3, a4};
    check_case(m1, 4, 3);

    int b1[] = {2, 3};
    int b2[] = {3, 7};
    int b3[] = {4, 3};
    int b4[] = {3, 7};
    int *m2[] = {b1, b2, b3, b4};
    check_case(m2, 4, 3);

    int c1[] = {1, 1};
    int *m3[] = {c1};
    check_case(m3, 1, 1);

    int d1[] = {1, 2};
    int d2[] = {2, 1};
    int d3[] = {2, 2};
    int *m4[] = {d1, d2, d3};
    check_case(m4, 3, 1);

    int e1[] = {5, 5};
    int e2[] = {5, 5};
    int *m5[] = {e1, e2};
    check_case(m5, 2, 2);

    puts("1725. Number of Rectangles That Can Form the Largest Square: OK");
    return 0;
}
