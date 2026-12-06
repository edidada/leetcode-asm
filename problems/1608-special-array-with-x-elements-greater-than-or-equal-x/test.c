#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int specialArray(int *nums, int numsSize);

int main(void)
{
    int a1[] = {3, 5};
    CHECK_EQ_INT(specialArray(a1, 2), 2);

    int a2[] = {0, 0};
    CHECK_EQ_INT(specialArray(a2, 2), -1);

    int a3[] = {0, 4, 3, 0, 4};
    CHECK_EQ_INT(specialArray(a3, 5), 3);

    int a4[] = {3, 6, 7, 7, 0};
    CHECK_EQ_INT(specialArray(a4, 5), -1);

    int a5[] = {3, 5, 6, 6, 5, 5};
    CHECK_EQ_INT(specialArray(a5, 6), 5);

    int a6[] = {1, 2, 3, 4, 5, 6, 7};
    CHECK_EQ_INT(specialArray(a6, 7), 4);

    int a7[] = {0, 1, 2};
    CHECK_EQ_INT(specialArray(a7, 3), -1);

    int a8[] = {1, 1, 1};
    CHECK_EQ_INT(specialArray(a8, 3), -1);

    puts("1608. Special Array With X Elements Greater Than or Equal X: OK");
    return 0;
}
