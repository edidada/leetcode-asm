#include <stdbool.h>
#include <stdint.h>

#include "test_util.h"

int findMiddleIndex(int *nums, int numsSize);

int main(void)
{
    int a1[] = {2, 3, -1, 8, 4};
    CHECK_EQ_INT(findMiddleIndex(a1, 5), 3);

    int a2[] = {1, -1, 4};
    CHECK_EQ_INT(findMiddleIndex(a2, 3), 2);

    int a3[] = {2, 5};
    CHECK_EQ_INT(findMiddleIndex(a3, 2), -1);

    int a4[] = {1, 2, 3};
    CHECK_EQ_INT(findMiddleIndex(a4, 3), -1);

    int a5[] = {1};
    CHECK_EQ_INT(findMiddleIndex(a5, 1), 0);

    int a6[] = {4, 0};
    CHECK_EQ_INT(findMiddleIndex(a6, 2), 0);

    int a7[] = {0, 0, 0};
    CHECK_EQ_INT(findMiddleIndex(a7, 3), 0);

    puts("1991. Find the Middle Index in Array: OK");
    return 0;
}
