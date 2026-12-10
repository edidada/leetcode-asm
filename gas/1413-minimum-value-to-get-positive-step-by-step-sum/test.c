#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int minStartValue(int *nums, int numsSize);

int main(void)
{
    int a1[] = {-3, 2, -3, 4, 2};
    CHECK_EQ_INT(minStartValue(a1, 5), 5);

    int a2[] = {1, 2};
    CHECK_EQ_INT(minStartValue(a2, 2), 1);

    int a3[] = {1, -2, -3};
    CHECK_EQ_INT(minStartValue(a3, 3), 5);

    int a4[] = {2, 3, 5};
    CHECK_EQ_INT(minStartValue(a4, 3), 1);

    int a5[] = {-1};
    CHECK_EQ_INT(minStartValue(a5, 1), 2);

    int a6[] = {-5, -4, -3};
    CHECK_EQ_INT(minStartValue(a6, 3), 13);

    puts("1413. Minimum Value to Get Positive Step by Step Sum: OK");
    return 0;
}
