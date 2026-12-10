#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

long long numberOfWeeks(int *milestones, int milestonesSize);

int main(void)
{
    int a1[] = {1, 2, 3, 4};
    CHECK_EQ_INT(numberOfWeeks(a1, 4), 10);

    int a2[] = {5, 2, 1};
    CHECK_EQ_INT(numberOfWeeks(a2, 3), 7);

    int a3[] = {3, 3, 3};
    CHECK_EQ_INT(numberOfWeeks(a3, 3), 9);

    int a4[] = {1, 1, 1};
    CHECK_EQ_INT(numberOfWeeks(a4, 3), 3);

    int a5[] = {1};
    CHECK_EQ_INT(numberOfWeeks(a5, 1), 1);

    int a6[] = {5, 5};
    CHECK_EQ_INT(numberOfWeeks(a6, 2), 10);

    int a7[] = {1000000000, 1};
    CHECK_EQ_INT(numberOfWeeks(a7, 2), 3);

    puts("1953. Maximum Number of Weeks for Which You Can Work: OK");
    return 0;
}
