#include "leetcode.h"
#include "test_util.h"

int shortestSubarray(int *nums, int numsSize, int k);

int main(void)
{
    int a1[] = {1};
    CHECK_EQ_INT(shortestSubarray(a1, 1, 1), 1);
    int a2[] = {1, 2};
    CHECK_EQ_INT(shortestSubarray(a2, 2, 4), -1);
    int a3[] = {2, -1, 2};
    CHECK_EQ_INT(shortestSubarray(a3, 3, 3), 3);
    int a4[] = {77, 19, 35, 10, 70, 89, 36, 48, 15, 10};
    CHECK_EQ_INT(shortestSubarray(a4, 10, 89), 1);
    puts("862. Shortest Subarray with Sum at Least K: OK");
    return 0;
}