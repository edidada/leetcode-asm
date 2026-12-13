#include "test_util.h"

int findPoisonedDuration(int *timeSeries, int timeSeriesSize, int duration);

int main(void)
{
    {
        int t[] = {1, 4};
        CHECK_EQ_INT(findPoisonedDuration(t, 2, 2), 4);
    }
    {
        int t[] = {1, 2};
        CHECK_EQ_INT(findPoisonedDuration(t, 2, 2), 3);
    }
    {
        int t[] = {1, 2, 3, 4, 5};
        CHECK_EQ_INT(findPoisonedDuration(t, 5, 5), 9);
    }
    {
        int t[] = {1, 2, 3, 4, 5, 6, 7, 8, 9, 10};
        CHECK_EQ_INT(findPoisonedDuration(t, 10, 1), 10);
    }

    puts("495. Teemo Attacking: OK");
    return 0;
}