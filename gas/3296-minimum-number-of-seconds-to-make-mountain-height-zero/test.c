#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

long long minNumberOfSeconds(int mountainHeight, int *workerTimes,
                             int workerTimesSize);

int main(void)
{
    int w1[] = {2, 1, 1};
    CHECK_EQ_INT(minNumberOfSeconds(4, w1, 3), 3);

    int w2[] = {5};
    CHECK_EQ_INT(minNumberOfSeconds(1, w2, 1), 5);

    int w3[] = {1};
    CHECK_EQ_INT(minNumberOfSeconds(2, w3, 1), 3);
    CHECK_EQ_INT(minNumberOfSeconds(3, w3, 1), 6);

    int w4[] = {1, 1};
    CHECK_EQ_INT(minNumberOfSeconds(4, w4, 2), 3);

    int w5[] = {3, 2, 1};
    CHECK_EQ_INT(minNumberOfSeconds(10, w5, 3), 15);

    int w6[] = {2, 3};
    CHECK_EQ_INT(minNumberOfSeconds(5, w6, 2), 12);

    int w7[] = {1, 1, 1};
    CHECK_EQ_INT(minNumberOfSeconds(1, w7, 3), 1);

    puts("3296. Minimum Number of Seconds to Make Mountain Height Zero: OK");
    return 0;
}
