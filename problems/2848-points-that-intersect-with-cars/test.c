#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int numberOfPoints(int **nums, int numsSize, int *numsColSize);

int main(void)
{
    int a1[] = {3, 6};
    int a2[] = {1, 5};
    int a3[] = {4, 7};
    int *g1[] = {a1, a2, a3};
    int c1[] = {2, 2, 2};
    CHECK_EQ_INT(numberOfPoints(g1, 3, c1), 7);

    int b1[] = {1, 3};
    int b2[] = {5, 8};
    int *g2[] = {b1, b2};
    int c2[] = {2, 2};
    CHECK_EQ_INT(numberOfPoints(g2, 2, c2), 7);

    int d1[] = {1, 10};
    int *g3[] = {d1};
    int c3[] = {2};
    CHECK_EQ_INT(numberOfPoints(g3, 1, c3), 10);

    int e1[] = {1, 1};
    int e2[] = {2, 2};
    int *g4[] = {e1, e2};
    int c4[] = {2, 2};
    CHECK_EQ_INT(numberOfPoints(g4, 2, c4), 2);

    int f1[] = {5, 5};
    int *g5[] = {f1};
    int c5[] = {2};
    CHECK_EQ_INT(numberOfPoints(g5, 1, c5), 1);

    puts("2848. Points That Intersect With Cars: OK");
    return 0;
}
