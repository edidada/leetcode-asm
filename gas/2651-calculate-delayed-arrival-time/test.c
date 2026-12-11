#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int findDelayedArrivalTime(int arrivalTime, int delayedTime);

int main(void)
{
    CHECK_EQ_INT(findDelayedArrivalTime(15, 5), 20);
    CHECK_EQ_INT(findDelayedArrivalTime(13, 11), 0);
    CHECK_EQ_INT(findDelayedArrivalTime(23, 9), 8);
    CHECK_EQ_INT(findDelayedArrivalTime(0, 0), 0);
    CHECK_EQ_INT(findDelayedArrivalTime(23, 23), 22);
    CHECK_EQ_INT(findDelayedArrivalTime(1, 24), 1);
    CHECK_EQ_INT(findDelayedArrivalTime(1, 48), 1);

    puts("2651. Calculate Delayed Arrival Time: OK");
    return 0;
}
