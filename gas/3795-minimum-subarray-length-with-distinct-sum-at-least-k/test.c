#include <stdbool.h>
#include "test_util.h"

int minLength(int *nums, int numsSize, int k);

int main(void)
{
    int a[] = {2, 2, 3, 1};
    CHECK_EQ_INT(minLength(a, 4, 4), 2);
    int b[] = {3, 2, 3, 4};
    CHECK_EQ_INT(minLength(b, 4, 5), 2);
    int c[] = {5, 5, 4};
    CHECK_EQ_INT(minLength(c, 3, 5), 1);
    int d[] = {1, 2};
    CHECK_EQ_INT(minLength(d, 2, 100), -1);
    int e[] = {1, 1, 1};
    CHECK_EQ_INT(minLength(e, 3, 2), -1);
    int f[] = {4, 1, 1, 4, 2};
    CHECK_EQ_INT(minLength(f, 5, 7), 3);

    puts("3795. Minimum Subarray Length With Distinct Sum At Least K: OK");
    return 0;
}