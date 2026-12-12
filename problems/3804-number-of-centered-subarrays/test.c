#include <stdbool.h>
#include "test_util.h"

int centeredSubarrays(int *nums, int numsSize);

int main(void)
{
    int a[] = {-1, 1, 0};
    CHECK_EQ_INT(centeredSubarrays(a, 3), 5);
    int b[] = {2, -3};
    CHECK_EQ_INT(centeredSubarrays(b, 2), 2);
    int c[] = {1};
    CHECK_EQ_INT(centeredSubarrays(c, 1), 1);
    int d[] = {0, 0};
    CHECK_EQ_INT(centeredSubarrays(d, 2), 3);
    int e[] = {3, -1, -2};
    CHECK_EQ_INT(centeredSubarrays(e, 3), 3);

    puts("3804. Number of Centered Subarrays: OK");
    return 0;
}