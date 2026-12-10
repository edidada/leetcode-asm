#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int findNumbers(int *nums, int numsSize);

int main(void)
{
    int a1[] = {12, 345, 2, 6, 7896};
    CHECK_EQ_INT(findNumbers(a1, 5), 2);

    int a2[] = {555, 901, 482, 1771};
    CHECK_EQ_INT(findNumbers(a2, 4), 1);

    int a3[] = {1, 2, 3};
    CHECK_EQ_INT(findNumbers(a3, 3), 0);

    int a4[] = {100000};
    CHECK_EQ_INT(findNumbers(a4, 1), 1);

    int a5[] = {10, 100, 1000, 10000};
    CHECK_EQ_INT(findNumbers(a5, 4), 2);

    int a6[] = {9, 99, 999, 9999, 99999};
    CHECK_EQ_INT(findNumbers(a6, 5), 2);

    puts("1295. Find Numbers with Even Number of Digits: OK");
    return 0;
}
