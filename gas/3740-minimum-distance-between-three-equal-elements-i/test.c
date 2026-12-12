#include "test_util.h"

int minimumDistance(int *nums, int numsSize);

int main(void)
{
    int a1[] = {1, 2, 1, 1, 3};
    CHECK_EQ_INT(minimumDistance(a1, 5), 6);

    int a2[] = {1, 1, 2, 3, 2, 1, 2};
    CHECK_EQ_INT(minimumDistance(a2, 7), 8);

    int a3[] = {1};
    CHECK_EQ_INT(minimumDistance(a3, 1), -1);

    int a4[] = {1, 1, 1};
    CHECK_EQ_INT(minimumDistance(a4, 3), 4);

    puts("3740. Minimum Distance Between Three Equal Elements I: OK");
    return 0;
}
