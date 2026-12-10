#include <stdbool.h>
#include <stdint.h>

#include "test_util.h"

int arraySign(int *nums, int numsSize);

int main(void)
{
    int a1[] = {-1, -2, -3, -4, 3, 2, 1};
    CHECK_EQ_INT(arraySign(a1, 7), 1);

    int a2[] = {1, 5, 0, 2, -3};
    CHECK_EQ_INT(arraySign(a2, 5), 0);

    int a3[] = {-1, 1, -1, 1, -1};
    CHECK_EQ_INT(arraySign(a3, 5), -1);

    int a4[] = {1, 2, 3};
    CHECK_EQ_INT(arraySign(a4, 3), 1);

    int a5[] = {-1};
    CHECK_EQ_INT(arraySign(a5, 1), -1);

    int a6[] = {0};
    CHECK_EQ_INT(arraySign(a6, 1), 0);

    int a7[] = {-1, -1};
    CHECK_EQ_INT(arraySign(a7, 2), 1);

    int a8[] = {-1, -1, -1};
    CHECK_EQ_INT(arraySign(a8, 3), -1);

    int a9[] = {9, 72, 34, 29, -49, -22, -77, -17, -25, -90, 19};
    CHECK_EQ_INT(arraySign(a9, 11), 1);

    puts("1822. Sign of the Product of an Array: OK");
    return 0;
}
