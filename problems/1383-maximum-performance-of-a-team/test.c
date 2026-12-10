#include "test_util.h"

int maxPerformance(int n, int *speed, int speedSize, int *efficiency,
                   int efficiencySize, int k);

int main(void)
{
    int s1[] = {2, 10, 3, 1, 5, 8};
    int e1[] = {5, 4, 3, 9, 7, 2};
    CHECK_EQ_INT(maxPerformance(6, s1, 6, e1, 6, 2), 60);
    CHECK_EQ_INT(maxPerformance(6, s1, 6, e1, 6, 3), 68);
    CHECK_EQ_INT(maxPerformance(6, s1, 6, e1, 6, 4), 72);

    int s2[] = {2, 8, 2};
    int e2[] = {2, 7, 1};
    CHECK_EQ_INT(maxPerformance(3, s2, 3, e2, 3, 2), 56);

    int s3[] = {1};
    int e3[] = {100000000};
    CHECK_EQ_INT(maxPerformance(1, s3, 1, e3, 1, 1), 100000000);
    puts("1383. Maximum Performance of a Team: OK");
    return 0;
}
