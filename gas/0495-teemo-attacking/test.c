#include "leetcode.h"
#include "test_util.h"

int findPoisonedDuration(int *timeSeries, int timeSeriesSize, int duration);

int main(void)
{
    int a[] = {1, 4};
    CHECK_EQ_INT(findPoisonedDuration(a, 2, 2), 4);

    int b[] = {1, 2};
    CHECK_EQ_INT(findPoisonedDuration(b, 2, 2), 3);

    int c[] = {1, 2, 3, 4, 5};
    CHECK_EQ_INT(findPoisonedDuration(c, 5, 5), 9);

    int d[] = {1, 2};
    CHECK_EQ_INT(findPoisonedDuration(d, 2, 1), 2);

    CHECK_EQ_INT(findPoisonedDuration(NULL, 0, 3), 0);

    puts("495. Teemo Attacking: OK");
    return 0;
}
