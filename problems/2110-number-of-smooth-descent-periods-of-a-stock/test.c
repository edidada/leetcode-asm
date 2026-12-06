#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

long long getDescentPeriods(int *prices, int pricesSize);

int main(void)
{
    int a1[] = {3, 2, 1, 4};
    CHECK_EQ_INT(getDescentPeriods(a1, 4), 7);

    int a2[] = {5, 4, 3, 2, 1};
    CHECK_EQ_INT(getDescentPeriods(a2, 5), 15);

    int a3[] = {8, 6, 7, 7};
    CHECK_EQ_INT(getDescentPeriods(a3, 4), 4);

    int a4[] = {1};
    CHECK_EQ_INT(getDescentPeriods(a4, 1), 1);

    int a5[] = {1, 2};
    CHECK_EQ_INT(getDescentPeriods(a5, 2), 2);

    puts("2110. Number of Smooth Descent Periods of a Stock: OK");
    return 0;
}
