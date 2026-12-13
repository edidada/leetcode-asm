#include <stdio.h>
#include <math.h>
#include "leetcode.h"
#include "test_util.h"

static int near(double a, double b) { return fabs(a - b) < 1e-9; }

int main(void) {
    int n1[] = {1, 3, -1, -3, 5, 3, 6, 7};
    int n2[] = {1, 2, 3, 4, 2, 3, 1, 4, 2};
    int n3[] = {1, 2};
    int n4[] = {2147483647, 2147483647};
    int rs = 0;
    double *r = medianSlidingWindow(n1, 8, 3, &rs);
    CHECK_EQ_INT(rs, 6);
    CHECK(near(r[0], 1.0) && near(r[1], -1.0) && near(r[2], -1.0) && near(r[3], 3.0) && near(r[4], 5.0) && near(r[5], 6.0));
    r = medianSlidingWindow(n2, 9, 4, &rs);
    CHECK_EQ_INT(rs, 6);
    CHECK(near(r[0], 2.5) && near(r[1], 2.5) && near(r[2], 3.0) && near(r[3], 2.5) && near(r[4], 2.5) && near(r[5], 2.5));
    r = medianSlidingWindow(n3, 2, 2, &rs);
    CHECK_EQ_INT(rs, 1);
    CHECK(near(r[0], 1.5));
    r = medianSlidingWindow(n4, 2, 2, &rs);
    CHECK_EQ_INT(rs, 1);
    CHECK(near(r[0], 2147483647.0));
    puts("480. Sliding Window Median: OK");
    return 0;
}