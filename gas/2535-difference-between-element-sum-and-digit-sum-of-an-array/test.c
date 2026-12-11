#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int differenceOfSum(int *nums, int numsSize);

int main(void)
{
    int a1[] = {1, 15, 6, 3};
    CHECK_EQ_INT(differenceOfSum(a1, 4), 9);

    int a2[] = {1, 2, 3, 4};
    CHECK_EQ_INT(differenceOfSum(a2, 4), 0);

    int a3[] = {10, 20, 30};
    CHECK_EQ_INT(differenceOfSum(a3, 3), 54);

    int a4[] = {100, 1000};
    CHECK_EQ_INT(differenceOfSum(a4, 2), 1098);

    int a5[] = {0};
    CHECK_EQ_INT(differenceOfSum(a5, 1), 0);

    int a6[] = {-15, 6};
    CHECK_EQ_INT(differenceOfSum(a6, 2), 21);

    puts("2535. Difference Between Element Sum and Digit Sum of an Array: OK");
    return 0;
}
