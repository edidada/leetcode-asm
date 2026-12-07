#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int countCompleteDayPairs(int *hours, int hoursSize);

int main(void)
{
    int a1[] = {12, 12, 30, 24, 24};
    CHECK_EQ_INT(countCompleteDayPairs(a1, 5), 2);

    int a2[] = {72, 48, 24, 3};
    CHECK_EQ_INT(countCompleteDayPairs(a2, 4), 3);

    int a3[] = {12, 12};
    CHECK_EQ_INT(countCompleteDayPairs(a3, 2), 1);

    int a4[] = {1, 2, 3};
    CHECK_EQ_INT(countCompleteDayPairs(a4, 3), 0);

    int a5[] = {24, 24, 24};
    CHECK_EQ_INT(countCompleteDayPairs(a5, 3), 3);

    puts("3184. Count Pairs That Form a Complete Day I: OK");
    return 0;
}
