#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int findMinimumTime(int *strength, int strengthSize, int k);

int main(void)
{
    int s1[] = {3, 4, 1};
    CHECK_EQ_INT(findMinimumTime(s1, 3, 1), 4);

    int s2[] = {2, 5, 4};
    CHECK_EQ_INT(findMinimumTime(s2, 3, 2), 5);

    int s3[] = {1};
    CHECK_EQ_INT(findMinimumTime(s3, 1, 5), 1);

    int s4[] = {10};
    CHECK_EQ_INT(findMinimumTime(s4, 1, 1), 10);

    int s5[] = {1, 1, 1};
    CHECK_EQ_INT(findMinimumTime(s5, 3, 1), 3);

    int s6[] = {5, 5};
    CHECK_EQ_INT(findMinimumTime(s6, 2, 3), 7);

    int s7[] = {8, 1};
    CHECK_EQ_INT(findMinimumTime(s7, 2, 2), 4);

    puts("3376. Minimum Time to Break Locks I: OK");
    return 0;
}
