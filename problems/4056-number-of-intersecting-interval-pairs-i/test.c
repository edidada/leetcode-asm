#include <stdbool.h>
#include "test_util.h"

int countIntersectingIntervals(int **intervals, int intervalsSize, int *intervalsColSize);

int main(void)
{
    int i0[] = {1, 2}, i1[] = {2, 3}, i2[] = {3, 4};
    int *a[] = {i0, i1, i2};
    int ca[3] = {2, 2, 2};
    CHECK_EQ_INT(countIntersectingIntervals(a, 3, ca), 2);

    int j0[] = {1, 5}, j1[] = {6, 9};
    int *b[] = {j0, j1};
    int cb[2] = {2, 2};
    CHECK_EQ_INT(countIntersectingIntervals(b, 2, cb), 0);

    int k0[] = {1, 3}, k1[] = {2, 6}, k2[] = {8, 10}, k3[] = {15, 18};
    int *c[] = {k0, k1, k2, k3};
    int cc[4] = {2, 2, 2, 2};
    CHECK_EQ_INT(countIntersectingIntervals(c, 4, cc), 1);

    puts("4056. Number of Intersecting Interval Pairs I: OK");
    return 0;
}