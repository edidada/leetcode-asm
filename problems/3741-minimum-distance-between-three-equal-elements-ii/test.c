#include "test_util.h"

int minimumDistance(int *nums, int numsSize);

int main(void)
{
    int a1[] = {1, 2, 1, 1, 3};
    CHECK_EQ_INT(minimumDistance(a1, 5), 6);

    int b1[] = {1, 1, 2, 3, 2, 1, 2};
    CHECK_EQ_INT(minimumDistance(b1, 7), 8);

    int c1[] = {1};
    CHECK_EQ_INT(minimumDistance(c1, 1), -1);

    puts("3741. Minimum Distance Between Three Equal Elements II: OK");
    return 0;
}
