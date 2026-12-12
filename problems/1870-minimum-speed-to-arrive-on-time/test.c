#include "test_util.h"

int minSpeedOnTime(int *dist, int distSize, double hour);

int main(void)
{
    int a[] = {1, 3, 2};
    CHECK_EQ_INT(minSpeedOnTime(a, 3, 6.0), 1);
    int b[] = {1, 3, 2};
    CHECK_EQ_INT(minSpeedOnTime(b, 3, 2.7), 3);
    int c[] = {1, 3, 2};
    CHECK_EQ_INT(minSpeedOnTime(c, 3, 1.9), -1);
    int d[] = {1, 1, 100000};
    CHECK_EQ_INT(minSpeedOnTime(d, 3, 2.01), 10000000);
    puts("1870. Minimum Speed to Arrive on Time: OK");
    return 0;
}
