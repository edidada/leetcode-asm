#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int maximumProduct(int *nums, int numsSize, int k);

int main(void)
{
    int a1[] = {0, 4};
    CHECK_EQ_INT(maximumProduct(a1, 2, 5), 20);

    int a2[] = {6, 3, 3, 2};
    CHECK_EQ_INT(maximumProduct(a2, 4, 2), 216);

    int a3[] = {1, 1, 1};
    CHECK_EQ_INT(maximumProduct(a3, 3, 3), 8);

    int a4[] = {2, 2, 2};
    CHECK_EQ_INT(maximumProduct(a4, 3, 1), 12);

    int a5[] = {1, 2, 3, 4, 5};
    CHECK_EQ_INT(maximumProduct(a5, 5, 4), 720);

    puts("2233. Maximum Product After K Increments: OK");
    return 0;
}
