#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int sumOfUnique(int *nums, int numsSize);

int main(void)
{
    int a1[] = {1, 2, 3, 2};
    CHECK_EQ_INT(sumOfUnique(a1, 4), 4);

    int a2[] = {1, 1, 1, 1, 1};
    CHECK_EQ_INT(sumOfUnique(a2, 5), 0);

    int a3[] = {1, 2, 3, 4, 5};
    CHECK_EQ_INT(sumOfUnique(a3, 5), 15);

    int a4[] = {10, 10, 20};
    CHECK_EQ_INT(sumOfUnique(a4, 3), 20);

    int a5[] = {7};
    CHECK_EQ_INT(sumOfUnique(a5, 1), 7);

    int a6[] = {1, 2, 3, 1, 2};
    CHECK_EQ_INT(sumOfUnique(a6, 5), 3);

    int a7[] = {100, 1, 100};
    CHECK_EQ_INT(sumOfUnique(a7, 3), 1);

    puts("1748. Sum of Unique Elements: OK");
    return 0;
}
