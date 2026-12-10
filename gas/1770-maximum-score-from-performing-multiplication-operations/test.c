#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int maximumScore(int *nums, int numsSize, int *multipliers,
                 int multipliersSize);

int main(void)
{
    int a1[] = {1, 2, 3};
    int m1[] = {3, 2, 1};
    CHECK_EQ_INT(maximumScore(a1, 3, m1, 3), 14);

    int a2[] = {-5, -3, -3, -2, 7, 1};
    int m2[] = {-10, -5, 3, 4, 6};
    CHECK_EQ_INT(maximumScore(a2, 6, m2, 5), 102);

    int a3[] = {0, 0};
    int m3[] = {1, 1};
    CHECK_EQ_INT(maximumScore(a3, 2, m3, 2), 0);

    int a4[] = {5};
    int m4[] = {-2};
    CHECK_EQ_INT(maximumScore(a4, 1, m4, 1), -10);

    int a5[] = {1, 2};
    int m5[] = {10};
    CHECK_EQ_INT(maximumScore(a5, 2, m5, 1), 20);

    puts("1770. Maximum Score from Performing Multiplication Operations: OK");
    return 0;
}
