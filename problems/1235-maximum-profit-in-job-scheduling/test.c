#include "test_util.h"

int jobScheduling(int *startTime, int *endTime, int *profit, int n);

int main(void)
{
    int s1[4] = {1, 2, 3, 3}, e1[4] = {3, 4, 5, 6}, p1[4] = {50, 10, 40, 70};
    CHECK_EQ_INT(jobScheduling(s1, e1, p1, 4), 120);

    int s2[5] = {1, 2, 3, 4, 6}, e2[5] = {3, 5, 10, 6, 9}, p2[5] = {20, 20, 100, 70, 60};
    CHECK_EQ_INT(jobScheduling(s2, e2, p2, 5), 150);

    int s3[3] = {1, 1, 1}, e3[3] = {2, 3, 4}, p3[3] = {5, 6, 4};
    CHECK_EQ_INT(jobScheduling(s3, e3, p3, 3), 6);

    int s4[1] = {1}, e4[1] = {2}, p4[1] = {9};
    CHECK_EQ_INT(jobScheduling(s4, e4, p4, 1), 9);
    puts("1235. Maximum Profit in Job Scheduling: OK");
    return 0;
}