#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int findBestValue(int *arr, int arrSize, int target);

int main(void)
{
    int a1[] = {4, 9, 3};
    CHECK_EQ_INT(findBestValue(a1, 3, 10), 3);

    int a2[] = {2, 3, 5};
    CHECK_EQ_INT(findBestValue(a2, 3, 10), 5);

    int a3[] = {60864, 25176, 27249, 21296, 20204};
    CHECK_EQ_INT(findBestValue(a3, 5, 56803), 11361);

    int a4[] = {1, 2, 3};
    CHECK_EQ_INT(findBestValue(a4, 3, 100), 3);

    int a5[] = {1, 2, 3};
    CHECK_EQ_INT(findBestValue(a5, 3, 0), 0);

    int a6[] = {1};
    CHECK_EQ_INT(findBestValue(a6, 1, 50), 1);

    puts("1300. Sum of Mutated Array Closest to Target: OK");
    return 0;
}
