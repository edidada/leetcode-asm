#include <stdbool.h>
#include <stdint.h>

#include "test_util.h"

long long maxStrength(int *nums, int numsSize);

int main(void)
{
    int a1[] = {3, -1, -5, 2, 5, -9};
    CHECK_EQ_INT(maxStrength(a1, 6), 1350);

    int a2[] = {-4, -5, -4};
    CHECK_EQ_INT(maxStrength(a2, 3), 20);

    int a3[] = {-1, 0};
    CHECK_EQ_INT(maxStrength(a3, 2), 0);

    int a4[] = {0};
    CHECK_EQ_INT(maxStrength(a4, 1), 0);

    int a5[] = {-1};
    CHECK_EQ_INT(maxStrength(a5, 1), -1);

    int a6[] = {2, 3};
    CHECK_EQ_INT(maxStrength(a6, 2), 6);

    int a7[] = {-2, -3, 0};
    CHECK_EQ_INT(maxStrength(a7, 3), 6);

    int a8[] = {-2, 0, 0};
    CHECK_EQ_INT(maxStrength(a8, 3), 0);

    puts("2708. Maximum Strength of a Group: OK");
    return 0;
}
