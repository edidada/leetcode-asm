#include "test_util.h"

int minimizeSum(int *nums, int numsSize);

int main(void)
{
    int a1[] = {1, 4, 7, 8, 5};
    CHECK_EQ_INT(minimizeSum(a1, 5), 3);

    int a2[] = {1, 4, 3};
    CHECK_EQ_INT(minimizeSum(a2, 3), 0);

    int a3[] = {1, 1, 1};
    CHECK_EQ_INT(minimizeSum(a3, 3), 0);

    puts("2567. Minimum Score by Changing Two Elements: OK");
    return 0;
}
