#include "test_util.h"

int findPoisonedDuration(int *timeSeries, int timeSeriesSize, int duration);

int main(void)
{
    int a1[] = {1, 4};
    CHECK_EQ_INT(findPoisonedDuration(a1, 2, 2), 4);

    int a2[] = {1, 2};
    CHECK_EQ_INT(findPoisonedDuration(a2, 2, 2), 3);

    int a3[] = {1, 2, 3, 4, 5};
    CHECK_EQ_INT(findPoisonedDuration(a3, 5, 1), 5);

    int a4[] = {1, 2};
    CHECK_EQ_INT(findPoisonedDuration(a4, 2, 10000000), 10000001);

    puts("495. Teemo Attacking: OK");
    return 0;
}
