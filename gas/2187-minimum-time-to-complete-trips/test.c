#include "test_util.h"

long long minimumTime(int *time, int timeSize, int totalTrips);

int main(void)
{
    int t1[] = {1, 2, 3};
    CHECK_EQ_INT(minimumTime(t1, 3, 5), 3);
    int t2[] = {2};
    CHECK_EQ_INT(minimumTime(t2, 1, 1), 2);
    int t3[] = {5, 10, 10};
    CHECK_EQ_INT(minimumTime(t3, 3, 9), 25);
    puts("2187. Minimum Time to Complete Trips: OK");
    return 0;
}
