#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int minOperations(int *nums, int numsSize);

int main(void)
{
    int a1[] = {0, 1, 1, 0};
    int a2[] = {1, 1, 1};
    int a3[] = {0, 0};
    int a4[] = {1, 0, 1, 0};
    int a5[] = {0, 1, 0, 1, 0};

    CHECK_EQ_INT(minOperations(a1, 4), 3);
    CHECK_EQ_INT(minOperations(a2, 3), 0);
    CHECK_EQ_INT(minOperations(a3, 2), 1);
    CHECK_EQ_INT(minOperations(a4, 4), 3);
    CHECK_EQ_INT(minOperations(a5, 5), 5);

    puts("3192. Minimum Operations to Make Binary Array Elements Equal to One II: OK");
    return 0;
}
