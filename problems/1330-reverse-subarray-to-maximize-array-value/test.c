#include "test_util.h"

int maxValueAfterReverse(int *nums, int numsSize);

int main(void)
{
    int a[] = {2, 3, 1, 5, 4};
    CHECK_EQ_INT(maxValueAfterReverse(a, 5), 10);
    int b[] = {2, 4, 9, 24, 2, 1, 10};
    CHECK_EQ_INT(maxValueAfterReverse(b, 7), 68);
    int c[] = {1, 1};
    CHECK_EQ_INT(maxValueAfterReverse(c, 2), 0);
    int d[] = {7};
    CHECK_EQ_INT(maxValueAfterReverse(d, 1), 0);
    int e[] = {0, 1, 0, 1, 0};
    CHECK_EQ_INT(maxValueAfterReverse(e, 5), 4);
    puts("1330. Reverse Subarray To Maximize Array Value: OK");
    return 0;
}