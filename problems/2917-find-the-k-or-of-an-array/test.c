#include "test_util.h"

int findKOr(int *nums, int numsSize, int k);

int main(void)
{
    int a1[] = {7, 12, 9, 8, 9, 15};
    CHECK_EQ_INT(findKOr(a1, 6, 4), 9);

    int a2[] = {2, 2, 2};
    CHECK_EQ_INT(findKOr(a2, 3, 2), 2);

    int a3[] = {1};
    CHECK_EQ_INT(findKOr(a3, 1, 1), 1);

    int a4[] = {1, 2, 4};
    CHECK_EQ_INT(findKOr(a4, 3, 2), 0);

    puts("2917. Find the K-or of an Array: OK");
    return 0;
}
