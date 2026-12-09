#include <stdbool.h>
#include "test_util.h"

int minimumDistance(int *nums, int numsSize);

int main(void)
{
    int a[] = {1, 2, 1, 1, 3};
    CHECK_EQ_INT(minimumDistance(a, 5), 6);
    int b[] = {1, 1, 2, 3, 2, 1, 2};
    CHECK_EQ_INT(minimumDistance(b, 7), 8);
    int c[] = {1};
    CHECK_EQ_INT(minimumDistance(c, 1), -1);
    int d[] = {1, 1, 1};
    CHECK_EQ_INT(minimumDistance(d, 3), 4);
    int e[] = {1, 2, 3, 4};
    CHECK_EQ_INT(minimumDistance(e, 4), -1);

    puts("3741. Minimum Distance Between Three Equal Elements II: OK");
    return 0;
}
