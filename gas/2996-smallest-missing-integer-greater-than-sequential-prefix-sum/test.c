#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int missingInteger(int *nums, int numsSize);

int main(void)
{
    int a1[] = {1, 2, 3, 2, 5};
    CHECK_EQ_INT(missingInteger(a1, 5), 6);

    int a2[] = {3, 4, 5, 1, 12, 14, 13};
    CHECK_EQ_INT(missingInteger(a2, 7), 15);

    int a3[] = {1, 2, 4};
    CHECK_EQ_INT(missingInteger(a3, 3), 3);

    int a4[] = {1};
    CHECK_EQ_INT(missingInteger(a4, 1), 2);

    int a5[] = {1, 2, 3, 4, 5};
    CHECK_EQ_INT(missingInteger(a5, 5), 15);

    puts("2996. Smallest Missing Integer Greater Than Sequential Prefix Sum: OK");
    return 0;
}
