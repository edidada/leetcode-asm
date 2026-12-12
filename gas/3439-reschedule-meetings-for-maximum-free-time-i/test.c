#include <stdbool.h>
#include <stdint.h>

#include "test_util.h"

int maxFreeTime(int eventTime, int k, int *startTime, int startTimeSize,
                int *endTime, int endTimeSize);

int main(void)
{
    int s1[] = {1, 3};
    int e1[] = {2, 5};
    CHECK_EQ_INT(maxFreeTime(5, 1, s1, 2, e1, 2), 2);

    int s2[] = {0, 2, 9};
    int e2[] = {1, 4, 10};
    CHECK_EQ_INT(maxFreeTime(10, 1, s2, 3, e2, 3), 6);

    int s3[] = {0, 1, 2, 3, 4};
    int e3[] = {1, 2, 3, 4, 5};
    CHECK_EQ_INT(maxFreeTime(5, 2, s3, 5, e3, 5), 0);

    int s4[] = {2, 6};
    int e4[] = {4, 8};
    CHECK_EQ_INT(maxFreeTime(10, 1, s4, 2, e4, 2), 4);

    int s5[] = {1};
    int e5[] = {3};
    CHECK_EQ_INT(maxFreeTime(4, 0, s5, 1, e5, 1), 1);

    puts("3439. Reschedule Meetings for Maximum Free Time I: OK");
    return 0;
}
