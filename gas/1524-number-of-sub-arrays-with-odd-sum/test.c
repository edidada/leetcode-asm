#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int numOfSubarrays(int *arr, int arrSize);

int main(void)
{
    int a1[] = {1, 3, 5};
    CHECK_EQ_INT(numOfSubarrays(a1, 3), 4);

    int a2[] = {2, 4, 6};
    CHECK_EQ_INT(numOfSubarrays(a2, 3), 0);

    int a3[] = {1, 2, 3, 4, 5, 6, 7};
    CHECK_EQ_INT(numOfSubarrays(a3, 7), 16);

    int a4[] = {1};
    CHECK_EQ_INT(numOfSubarrays(a4, 1), 1);

    int a5[] = {2};
    CHECK_EQ_INT(numOfSubarrays(a5, 1), 0);

    int a6[] = {1, 2};
    CHECK_EQ_INT(numOfSubarrays(a6, 2), 2);

    puts("1524. Number of Sub-arrays With Odd Sum: OK");
    return 0;
}
