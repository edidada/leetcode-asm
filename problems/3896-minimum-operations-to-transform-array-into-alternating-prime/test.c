#include <stdbool.h>
#include "test_util.h"

int minOperations(int *nums, int numsSize);

int main(void)
{
    int a[] = {2, 1};
    CHECK_EQ_INT(minOperations(a, 2), 0);
    int b[] = {1, 2};
    CHECK_EQ_INT(minOperations(b, 2), 3);
    int c[] = {3, 5};
    CHECK_EQ_INT(minOperations(c, 2), 1);
    int d[] = {4, 3};
    CHECK_EQ_INT(minOperations(d, 2), 2);
    int e[] = {0, 2, 1};
    CHECK_EQ_INT(minOperations(e, 3), 5);

    puts("3896. Minimum Operations to Transform Array into Alternating Prime: OK");
    return 0;
}