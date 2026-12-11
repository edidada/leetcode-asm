#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int findNonMinOrMax(int *nums, int numsSize);

int main(void)
{
    int a1[] = {3, 1, 2};
    CHECK_EQ_INT(findNonMinOrMax(a1, 3), 2);

    int a2[] = {1, 2};
    CHECK_EQ_INT(findNonMinOrMax(a2, 2), -1);

    int a3[] = {2, 4, 1, 3};
    CHECK_EQ_INT(findNonMinOrMax(a3, 4), 2);

    int a4[] = {3, 2, 1};
    CHECK_EQ_INT(findNonMinOrMax(a4, 3), 2);

    int a5[] = {5, 1, 9, 3};
    CHECK_EQ_INT(findNonMinOrMax(a5, 4), 5);

    int a6[] = {1, 5, 9};
    CHECK_EQ_INT(findNonMinOrMax(a6, 3), 5);

    int a7[] = {42};
    CHECK_EQ_INT(findNonMinOrMax(a7, 1), -1);

    puts("2733. Neither Minimum nor Maximum: OK");
    return 0;
}
