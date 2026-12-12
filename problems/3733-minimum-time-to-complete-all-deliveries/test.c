#include "test_util.h"

long long minimumTime(int *d, int dSize, int *r, int rSize);

int main(void)
{
    int d1[] = {3, 1}, r1[] = {2, 3};
    CHECK_EQ_INT(minimumTime(d1, 2, r1, 2), 5);

    int d2[] = {1, 3}, r2[] = {2, 2};
    CHECK_EQ_INT(minimumTime(d2, 2, r2, 2), 7);

    int d3[] = {2, 1}, r3[] = {3, 4};
    CHECK_EQ_INT(minimumTime(d3, 2, r3, 2), 3);

    puts("3733. Minimum Time to Complete All Deliveries: OK");
    return 0;
}
