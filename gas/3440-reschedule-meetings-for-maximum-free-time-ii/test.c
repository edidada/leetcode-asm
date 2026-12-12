#include <stdbool.h>
#include <stdint.h>

#include "test_util.h"

int maxFreeTime(int eventTime, int *startTime, int startTimeSize,
                int *endTime, int endTimeSize);

int main(void)
{
    int s1[] = {1, 3};
    int e1[] = {2, 5};
    CHECK_EQ_INT(maxFreeTime(5, s1, 2, e1, 2), 2);

    int s2[] = {0, 2, 9};
    int e2[] = {1, 4, 10};
    CHECK_EQ_INT(maxFreeTime(10, s2, 3, e2, 3), 6);

    int s3[] = {0, 1, 2, 3, 4};
    int e3[] = {1, 2, 3, 4, 5};
    CHECK_EQ_INT(maxFreeTime(5, s3, 5, e3, 5), 0);

    int s4[] = {2, 6};
    int e4[] = {4, 8};
    CHECK_EQ_INT(maxFreeTime(10, s4, 2, e4, 2), 6);

    int s5[] = {0, 10};
    int e5[] = {5, 15};
    CHECK_EQ_INT(maxFreeTime(20, s5, 2, e5, 2), 10);

    puts("3440. Reschedule Meetings for Maximum Free Time II: OK");
    return 0;
}
