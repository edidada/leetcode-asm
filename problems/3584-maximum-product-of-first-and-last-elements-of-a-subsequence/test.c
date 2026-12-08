#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

long long maximumProduct(int *nums, int numsSize);

int main(void)
{
    int a1[] = {2, 3, 4};
    CHECK_EQ_INT(maximumProduct(a1, 3), 12);

    int a2[] = {-1, -2, -3};
    CHECK_EQ_INT(maximumProduct(a2, 3), 6);

    int a3[] = {1, -2, 3, -4};
    CHECK_EQ_INT(maximumProduct(a3, 4), 8);

    int a4[] = {5, 1, 2};
    CHECK_EQ_INT(maximumProduct(a4, 3), 10);

    int a5[] = {0, 5, -5};
    CHECK_EQ_INT(maximumProduct(a5, 3), 0);

    int a6[] = {2, 2};
    CHECK_EQ_INT(maximumProduct(a6, 2), 4);

    int a7[] = {-5, -4, 1, 2};
    CHECK_EQ_INT(maximumProduct(a7, 4), 20);

    puts("3584. Maximum Product of First and Last Elements of a Subsequence: OK");
    return 0;
}
