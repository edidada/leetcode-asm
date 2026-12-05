#include <stdbool.h>
#include <stdint.h>

#include "test_util.h"

int findGCD(int *nums, int numsSize);

int main(void)
{
    int a1[] = {2, 5, 6, 9, 10};
    CHECK_EQ_INT(findGCD(a1, 5), 2);

    int a2[] = {7, 5, 6, 8, 3};
    CHECK_EQ_INT(findGCD(a2, 5), 1);

    int a3[] = {3, 3};
    CHECK_EQ_INT(findGCD(a3, 2), 3);

    int a4[] = {10, 4};
    CHECK_EQ_INT(findGCD(a4, 2), 2);

    int a5[] = {1000, 1000, 1000};
    CHECK_EQ_INT(findGCD(a5, 3), 1000);

    int a6[] = {6, 12, 18, 24};
    CHECK_EQ_INT(findGCD(a6, 4), 6);

    puts("1979. Find Greatest Common Divisor of Array: OK");
    return 0;
}
