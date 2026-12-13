#include <stdio.h>
#include "leetcode.h"
#include "test_util.h"

int main(void)
{
    int s1[] = {2, 3};
    int s3[] = {5};

    struct Employee a1[] = {
        {1, 5, s1, 2},
        {2, 3, 0, 0},
        {3, 3, 0, 0},
    };
    struct Employee *p1[] = {&a1[0], &a1[1], &a1[2]};

    struct Employee a2[] = {
        {1, 2, s3, 1},
        {5, -3, 0, 0},
    };
    struct Employee *p2[] = {&a2[0], &a2[1]};

    int t1[] = {3};
    int t2[] = {3};
    int t3[] = {1};
    struct Employee a3[] = {
        {1, 1, t1, 1},
        {2, 1, t2, 1},
        {3, 1, t3, 0},
    };
    struct Employee *p3[] = {&a3[0], &a3[1], &a3[2]};

    CHECK_EQ_INT(getImportance(p1, 3, 1), 11);
    CHECK_EQ_INT(getImportance(p1, 3, 2), 3);
    CHECK_EQ_INT(getImportance(p2, 2, 1), -1);
    CHECK_EQ_INT(getImportance(p2, 2, 5), -3);
    CHECK_EQ_INT(getImportance(p3, 3, 1), 2);
    CHECK_EQ_INT(getImportance(p3, 3, 3), 1);

    puts("690. Employee Importance: OK");
    return 0;
}