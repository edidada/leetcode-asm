#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int maxProduct(int *nums, int numsSize);

int main(void)
{
    int a1[] = {3, 4, 5, 2};
    CHECK_EQ_INT(maxProduct(a1, 4), 12);

    int a2[] = {1, 5, 4, 5};
    CHECK_EQ_INT(maxProduct(a2, 4), 16);

    int a3[] = {3, 7};
    CHECK_EQ_INT(maxProduct(a3, 2), 12);

    int a4[] = {10, 10};
    CHECK_EQ_INT(maxProduct(a4, 2), 81);

    int a5[] = {1, 1};
    CHECK_EQ_INT(maxProduct(a5, 2), 0);

    int a6[] = {9, 2, 8, 9, 1};
    CHECK_EQ_INT(maxProduct(a6, 5), 64);

    puts("1464. Maximum Product of Two Elements in an Array: OK");
    return 0;
}
