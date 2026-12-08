#include <stdbool.h>
#include <stdint.h>

#include "test_util.h"

int maxLength(int *nums, int numsSize);

int main(void)
{
    int a1[] = {1, 2, 1, 2, 1, 2};
    CHECK_EQ_INT(maxLength(a1, 6), 3);

    int a2[] = {2, 3, 4, 3, 4};
    CHECK_EQ_INT(maxLength(a2, 5), 2);

    int a3[] = {1, 1, 1, 1};
    CHECK_EQ_INT(maxLength(a3, 4), 4);

    int a4[] = {1, 2, 3};
    CHECK_EQ_INT(maxLength(a4, 3), 3);

    int a5[] = {3, 2, 6};
    CHECK_EQ_INT(maxLength(a5, 3), 2);

    int a6[] = {10, 10};
    CHECK_EQ_INT(maxLength(a6, 2), 1);

    int a7[] = {2, 4};
    CHECK_EQ_INT(maxLength(a7, 2), 1);

    int a8[] = {1, 2};
    CHECK_EQ_INT(maxLength(a8, 2), 2);

    puts("3411. Maximum Subarray With Equal Products: OK");
    return 0;
}
