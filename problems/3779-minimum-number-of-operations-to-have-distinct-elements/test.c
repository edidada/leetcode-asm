#include <stdbool.h>
#include "test_util.h"

int minOperations(int *nums, int numsSize);

int main(void)
{
    int a[] = {3, 8, 3, 6, 5, 8};
    CHECK_EQ_INT(minOperations(a, 6), 1);
    int b[] = {2, 2};
    CHECK_EQ_INT(minOperations(b, 2), 1);
    int c[] = {4, 3, 5, 1, 2};
    CHECK_EQ_INT(minOperations(c, 5), 0);
    int d[] = {1, 1, 1, 2};
    CHECK_EQ_INT(minOperations(d, 4), 1);
    int e[] = {1, 2, 1, 2, 3, 4};
    CHECK_EQ_INT(minOperations(e, 6), 1);

    puts("3779. Minimum Number of Operations to Have Distinct Elements: OK");
    return 0;
}