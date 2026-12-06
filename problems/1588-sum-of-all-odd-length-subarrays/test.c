#include <stdbool.h>
#include <stdint.h>

#include "test_util.h"

int sumOddLengthSubarrays(int *arr, int arrSize);

int main(void)
{
    int a1[] = {1, 4, 2, 5, 3};
    CHECK_EQ_INT(sumOddLengthSubarrays(a1, 5), 58);

    int a2[] = {1, 2};
    CHECK_EQ_INT(sumOddLengthSubarrays(a2, 2), 3);

    int a3[] = {10};
    CHECK_EQ_INT(sumOddLengthSubarrays(a3, 1), 10);

    int a4[] = {1, 2, 3, 4, 5};
    CHECK_EQ_INT(sumOddLengthSubarrays(a4, 5), 57);

    int a5[] = {7, 7, 7};
    CHECK_EQ_INT(sumOddLengthSubarrays(a5, 3), 42);

    puts("1588. Sum of All Odd Length Subarrays: OK");
    return 0;
}
