#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int averageValue(int *nums, int numsSize);

int main(void)
{
    int a1[] = {1, 3, 6, 10, 12, 15};
    CHECK_EQ_INT(averageValue(a1, 6), 9);

    int a2[] = {1, 2, 4, 7, 10};
    CHECK_EQ_INT(averageValue(a2, 5), 0);

    int a3[] = {6, 6, 6};
    CHECK_EQ_INT(averageValue(a3, 3), 6);

    int a4[] = {3, 6, 9, 12};
    CHECK_EQ_INT(averageValue(a4, 4), 9);

    int a5[] = {2, 4, 8};
    CHECK_EQ_INT(averageValue(a5, 3), 0);

    int a6[] = {0, 6};
    CHECK_EQ_INT(averageValue(a6, 2), 3);

    puts("2455. Average Value of Even Numbers That Are Divisible by Three: OK");
    return 0;
}
