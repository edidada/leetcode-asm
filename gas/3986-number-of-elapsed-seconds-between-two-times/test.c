#include <stdbool.h>
#include "test_util.h"

int secondsBetweenTimes(char *startTime, char *endTime);

int main(void)
{
    char a1[] = "01:00:00", a2[] = "01:00:25";
    CHECK_EQ_INT(secondsBetweenTimes(a1, a2), 25);
    char b1[] = "12:34:56", b2[] = "13:00:00";
    CHECK_EQ_INT(secondsBetweenTimes(b1, b2), 1504);
    char c1[] = "23:59:59", c2[] = "00:00:01";
    CHECK_EQ_INT(secondsBetweenTimes(c1, c2), 2);
    char d1[] = "10:00:00", d2[] = "10:00:00";
    CHECK_EQ_INT(secondsBetweenTimes(d1, d2), 0);

    puts("3986. Number of Elapsed Seconds Between Two Times: OK");
    return 0;
}