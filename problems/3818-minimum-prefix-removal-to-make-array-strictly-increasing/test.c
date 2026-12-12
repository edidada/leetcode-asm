#include <stdbool.h>
#include "test_util.h"

int minimumPrefixLength(int *nums, int numsSize);

int main(void)
{
    int a[] = {1, -1, 2, 3, 3, 4, 5};
    CHECK_EQ_INT(minimumPrefixLength(a, 7), 4);
    int b[] = {4, 3, -2, -5};
    CHECK_EQ_INT(minimumPrefixLength(b, 4), 3);
    int c[] = {1, 2, 3, 4};
    CHECK_EQ_INT(minimumPrefixLength(c, 4), 0);
    int d[] = {5};
    CHECK_EQ_INT(minimumPrefixLength(d, 1), 0);
    int e[] = {2, 2};
    CHECK_EQ_INT(minimumPrefixLength(e, 2), 1);

    puts("3818. Minimum Prefix Removal to Make Array Strictly Increasing: OK");
    return 0;
}