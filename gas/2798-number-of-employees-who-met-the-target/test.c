#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int numberOfEmployeesWhoMetTarget(int *hours, int hoursSize, int target);

int main(void)
{
    int a1[] = {0, 1, 2, 3, 4};
    CHECK_EQ_INT(numberOfEmployeesWhoMetTarget(a1, 5, 2), 3);

    int a2[] = {5, 1, 4, 2, 2};
    CHECK_EQ_INT(numberOfEmployeesWhoMetTarget(a2, 5, 6), 0);

    int a3[] = {10};
    CHECK_EQ_INT(numberOfEmployeesWhoMetTarget(a3, 1, 10), 1);

    int a4[] = {1, 1, 1};
    CHECK_EQ_INT(numberOfEmployeesWhoMetTarget(a4, 3, 2), 0);

    int a5[] = {100, 100};
    CHECK_EQ_INT(numberOfEmployeesWhoMetTarget(a5, 2, 50), 2);

    int a6[] = {0};
    CHECK_EQ_INT(numberOfEmployeesWhoMetTarget(a6, 1, 0), 1);

    puts("2798. Number of Employees Who Met the Target: OK");
    return 0;
}
