#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int maxSum(int *nums, int numsSize);

int main(void)
{
    int a1[] = {112, 131, 411};
    CHECK_EQ_INT(maxSum(a1, 3), -1);

    int a2[] = {2536, 1613, 3366, 162};
    CHECK_EQ_INT(maxSum(a2, 4), 5902);

    int a3[] = {51, 71, 17, 24, 42};
    CHECK_EQ_INT(maxSum(a3, 5), 88);

    int a4[] = {1, 2, 3, 4};
    CHECK_EQ_INT(maxSum(a4, 4), -1);

    int a5[] = {84, 91, 18, 95};
    CHECK_EQ_INT(maxSum(a5, 4), 186);

    int a6[] = {9};
    CHECK_EQ_INT(maxSum(a6, 1), -1);

    int a7[] = {19, 9, 90};
    CHECK_EQ_INT(maxSum(a7, 3), 109);

    puts("2815. Max Pair Sum in an Array: OK");
    return 0;
}
