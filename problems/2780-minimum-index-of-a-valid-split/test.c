#include "test_util.h"

int minimumIndex(int *nums, int numsSize);

int main(void)
{
    int a1[] = {1, 2, 2, 2};
    CHECK_EQ_INT(minimumIndex(a1, 4), 2);

    int a2[] = {2, 1, 3, 1, 1, 1, 7, 1, 2, 1};
    CHECK_EQ_INT(minimumIndex(a2, 10), 4);

    int a3[] = {3, 3, 3, 3, 7, 2, 2};
    CHECK_EQ_INT(minimumIndex(a3, 7), -1);

    puts("2780. Minimum Index of a Valid Split: OK");
    return 0;
}
