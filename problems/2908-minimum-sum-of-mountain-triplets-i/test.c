#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int minimumSumMountain(int *nums, int numsSize);

int main(void)
{
    int a1[] = {8, 6, 1, 5, 3};
    CHECK_EQ_INT(minimumSumMountain(a1, 5), 9);

    int a2[] = {5, 4, 8, 7, 10, 2};
    CHECK_EQ_INT(minimumSumMountain(a2, 6), 13);

    int a3[] = {6, 5, 4, 3, 4, 5};
    CHECK_EQ_INT(minimumSumMountain(a3, 6), -1);

    int a4[] = {1, 2, 3};
    CHECK_EQ_INT(minimumSumMountain(a4, 3), -1);

    int a5[] = {3, 1, 2};
    CHECK_EQ_INT(minimumSumMountain(a5, 3), -1);

    puts("2908. Minimum Sum of Mountain Triplets I: OK");
    return 0;
}
