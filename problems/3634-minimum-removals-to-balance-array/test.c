#include "test_util.h"

int minRemoval(int *nums, int numsSize, int k);

int main(void)
{
    int a1[] = {2, 1, 3};
    CHECK_EQ_INT(minRemoval(a1, 3, 2), 1);

    int a2[] = {1, 3, 4, 9};
    CHECK_EQ_INT(minRemoval(a2, 4, 3), 1);

    int a3[] = {1, 1};
    CHECK_EQ_INT(minRemoval(a3, 2, 1), 0);

    puts("3634. Minimum Removals to Balance Array: OK");
    return 0;
}
