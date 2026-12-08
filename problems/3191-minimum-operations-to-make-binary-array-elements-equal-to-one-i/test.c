#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int minOperations(int *nums, int numsSize);

int main(void)
{
    int a1[] = {0, 1, 1, 1, 0, 0};
    int a2[] = {0, 1, 1, 1};
    int a3[] = {1, 1, 1};
    int a4[] = {0, 0, 0};
    int a5[] = {0, 0, 1, 0, 0};

    CHECK_EQ_INT(minOperations(a1, 6), 3);
    CHECK_EQ_INT(minOperations(a2, 4), -1);
    CHECK_EQ_INT(minOperations(a3, 3), 0);
    CHECK_EQ_INT(minOperations(a4, 3), 1);
    CHECK_EQ_INT(minOperations(a5, 5), 2);

    puts("3191. Minimum Operations to Make Binary Array Elements Equal to One I: OK");
    return 0;
}
