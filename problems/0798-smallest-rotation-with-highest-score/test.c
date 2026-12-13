#include "leetcode.h"
#include "test_util.h"

int bestRotation(int *nums, int numsSize);

int main(void)
{
    int a1[] = {2, 3, 1, 4, 0};
    CHECK_EQ_INT(bestRotation(a1, 5), 3);

    int a2[] = {1, 3, 0, 2, 4};
    CHECK_EQ_INT(bestRotation(a2, 5), 0);

    int a3[] = {0};
    CHECK_EQ_INT(bestRotation(a3, 1), 0);

    puts("798. Smallest Rotation with Highest Score: OK");
    return 0;
}