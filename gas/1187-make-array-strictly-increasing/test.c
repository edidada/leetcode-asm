#include "test_util.h"

int makeArrayIncreasing(int *a1, int n1, int *a2, int n2);

int main(void)
{
    int a1[5] = {1, 5, 3, 6, 7};
    int a2[4] = {1, 3, 2, 4};
    CHECK_EQ_INT(makeArrayIncreasing(a1, 5, a2, 4), 1);

    int b1[5] = {1, 5, 3, 6, 7};
    int b2[4] = {1, 6, 3, 3};
    CHECK_EQ_INT(makeArrayIncreasing(b1, 5, b2, 4), -1);

    int g1[4] = {1, 3, 5, 7};
    int g2[1] = {9};
    CHECK_EQ_INT(makeArrayIncreasing(g1, 4, g2, 1), 0);

    int c1[5] = {1, 2, 3, 4, 5};
    int c2[1] = {1};
    CHECK_EQ_INT(makeArrayIncreasing(c1, 5, c2, 1), 0);

    int d1[3] = {4, 2, 6};
    int d2[3] = {1, 2, 3};
    CHECK_EQ_INT(makeArrayIncreasing(d1, 3, d2, 3), 1);

    int e1[3] = {1, 1, 1};
    int e2[3] = {1, 2, 3};
    CHECK_EQ_INT(makeArrayIncreasing(e1, 3, e2, 3), 2);
    int h1[3] = {1, 1, 1};
    int h2[1] = {5};
    CHECK_EQ_INT(makeArrayIncreasing(h1, 3, h2, 1), -1);
    puts("1187. Make Array Strictly Increasing: OK");
    return 0;
}