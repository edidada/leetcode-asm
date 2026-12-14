#include <stdio.h>
#include "leetcode.h"
#include "test_util.h"

static void near(double a, double e)
{
    double d = a - e;
    if (d < 0)
        d = -d;
    CHECK(d <= 1e-5);
}

int main(void)
{
    int q1[] = {10, 20, 5};
    int w1[] = {70, 50, 30};
    near(mincostToHireWorkers(q1, 3, w1, 3, 2), 105.0);

    int q2[] = {3, 1, 10, 10, 1};
    int w2[] = {1, 2, 3, 1, 2};
    near(mincostToHireWorkers(q2, 5, w2, 5, 3), 7.666666666666667);

    int q3[] = {5};
    int w3[] = {10};
    near(mincostToHireWorkers(q3, 1, w3, 1, 1), 10.0);

    int q4[] = {4, 5, 6};
    int w4[] = {8, 10, 12};
    near(mincostToHireWorkers(q4, 3, w4, 3, 3), 30.0);

    puts("857. Minimum Cost to Hire K Workers: OK");
    return 0;
}
