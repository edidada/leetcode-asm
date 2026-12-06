#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int sumOfBeauties(int *nums, int numsSize);

int main(void)
{
    int a1[] = {1, 2, 3};
    CHECK_EQ_INT(sumOfBeauties(a1, 3), 2);

    int a2[] = {1, 2, 3, 4};
    CHECK_EQ_INT(sumOfBeauties(a2, 4), 4);

    int a3[] = {3, 2, 1};
    CHECK_EQ_INT(sumOfBeauties(a3, 3), 0);

    int a4[] = {1, 3, 2, 4};
    CHECK_EQ_INT(sumOfBeauties(a4, 4), 0);

    int a5[] = {2, 4, 6, 4};
    CHECK_EQ_INT(sumOfBeauties(a5, 4), 1);

    int a6[] = {1, 2, 3, 2};
    CHECK_EQ_INT(sumOfBeauties(a6, 4), 1);

    int a7[] = {2, 1, 3};
    CHECK_EQ_INT(sumOfBeauties(a7, 3), 0);

    puts("2012. Sum of Beauty in the Array: OK");
    return 0;
}
