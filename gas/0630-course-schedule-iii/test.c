#include <stdio.h>
#include "leetcode.h"
#include "test_util.h"

int main(void)
{
    int x0[] = {100, 200};
    int x1[] = {1000, 1250};
    int x2[] = {200, 1300};
    int x3[] = {2000, 3200};
    int *c1[4] = {x0, x1, x2, x3};
    int s1[4] = {2, 2, 2, 2};
    CHECK_EQ_INT(scheduleCourse(c1, 4, s1), 3);

    int y0[] = {1, 2};
    int *c2[1] = {y0};
    int s2[1] = {2};
    CHECK_EQ_INT(scheduleCourse(c2, 1, s2), 1);

    int z0[] = {3, 2};
    int z1[] = {4, 3};
    int *c3[2] = {z0, z1};
    int s3[2] = {2, 2};
    CHECK_EQ_INT(scheduleCourse(c3, 2, s3), 0);

    int w0[] = {5, 5};
    int w1[] = {4, 6};
    int w2[] = {3, 7};
    int *c4[3] = {w0, w1, w2};
    int s4[3] = {2, 2, 2};
    CHECK_EQ_INT(scheduleCourse(c4, 3, s4), 2);
    puts("630. Course Schedule III: OK");
    return 0;
}