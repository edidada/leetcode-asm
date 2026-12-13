#include "leetcode.h"
#include "test_util.h"

int main(void)
{
    int i1[] = {1, 2}, i2[] = {2, 3}, i3[] = {3, 4}, i4[] = {1, 3};
    int *a[] = {i1, i2, i3, i4};
    int cs[] = {2, 2, 2, 2};
    CHECK_EQ_INT(eraseOverlapIntervals(a, 4, cs), 1);

    int j1[] = {1, 2}, j2[] = {1, 2}, j3[] = {1, 2};
    int *b[] = {j1, j2, j3};
    int cs2[] = {2, 2, 2};
    CHECK_EQ_INT(eraseOverlapIntervals(b, 3, cs2), 2);

    int k1[] = {1, 2}, k2[] = {2, 3};
    int *c[] = {k1, k2};
    int cs3[] = {2, 2};
    CHECK_EQ_INT(eraseOverlapIntervals(c, 2, cs3), 0);

    int m1[] = {1, 100}, m2[] = {11, 22}, m3[] = {1, 11}, m4[] = {2, 12};
    int *d[] = {m1, m2, m3, m4};
    int cs4[] = {2, 2, 2, 2};
    CHECK_EQ_INT(eraseOverlapIntervals(d, 4, cs4), 2);

    puts("435. Non-overlapping Intervals: OK");
    return 0;
}