#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int minOperationsEqualize(int *nums, int numsSize);

int main(void)
{
    int a1[] = {1, 1, 2};
    CHECK_EQ_INT(minOperationsEqualize(a1, 3), 1);

    int a2[] = {1, 1, 1, 2, 3};
    CHECK_EQ_INT(minOperationsEqualize(a2, 5), 2);

    int a3[] = {1, 2, 3};
    CHECK_EQ_INT(minOperationsEqualize(a3, 3), 0);

    int a4[] = {4, 4, 6, 6, 6, 8};
    CHECK_EQ_INT(minOperationsEqualize(a4, 6), 0);

    int a5[] = {5, 5, 5, 5};
    CHECK_EQ_INT(minOperationsEqualize(a5, 4), 0);

    int a6[] = {1, 1, 1, 1, 2, 2};
    CHECK_EQ_INT(minOperationsEqualize(a6, 6), 2);

    puts("3674. Minimum Operations to Equalize Array: OK");
    return 0;
}
