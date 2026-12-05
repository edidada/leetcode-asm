#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int areaOfMaxDiagonal(int **dimensions, int dimensionsSize,
                      int *dimensionsColSize);

int main(void)
{
    int a1[] = {9, 3};
    int a2[] = {8, 6};
    int *g1[] = {a1, a2};
    int c1[] = {2, 2};
    CHECK_EQ_INT(areaOfMaxDiagonal(g1, 2, c1), 48);

    int b1[] = {3, 4};
    int b2[] = {4, 3};
    int *g2[] = {b1, b2};
    int c2[] = {2, 2};
    CHECK_EQ_INT(areaOfMaxDiagonal(g2, 2, c2), 12);

    int d1[] = {5, 5};
    int d2[] = {1, 7};
    int *g3[] = {d1, d2};
    int c3[] = {2, 2};
    CHECK_EQ_INT(areaOfMaxDiagonal(g3, 2, c3), 25);

    int e1[] = {1, 1};
    int *g4[] = {e1};
    int c4[] = {2};
    CHECK_EQ_INT(areaOfMaxDiagonal(g4, 1, c4), 1);

    int f1[] = {2, 6};
    int f2[] = {3, 5};
    int fr[] = {4, 4};
    int *g5[] = {f1, f2, fr};
    int c5[] = {2, 2, 2};
    CHECK_EQ_INT(areaOfMaxDiagonal(g5, 3, c5), 12);

    puts("3000. Maximum Area of Longest Diagonal Rectangle: OK");
    return 0;
}
