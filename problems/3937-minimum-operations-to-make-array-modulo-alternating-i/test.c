#include <stdbool.h>
#include "test_util.h"

int minOperations(int *nums, int numsSize, int k);

int main(void)
{
    int a[] = {1, 2, 3, 4};
    CHECK_EQ_INT(minOperations(a, 4, 2), 0);
    int b[] = {1, 1, 1};
    CHECK_EQ_INT(minOperations(b, 3, 2), 1);
    int c[] = {0, 0, 0, 0};
    CHECK_EQ_INT(minOperations(c, 4, 3), 2);
    int d[] = {2, 4};
    CHECK_EQ_INT(minOperations(d, 2, 3), 0);
    int e[] = {3};
    CHECK_EQ_INT(minOperations(e, 1, 5), 0);

    puts("3937. Minimum Operations to Make Array Modulo Alternating I: OK");
    return 0;
}