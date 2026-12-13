#include "leetcode.h"
#include "test_util.h"

char *largestNumber(int *nums, int numsSize);

int main(void)
{
    int a[] = {10, 2};
    CHECK_STR_EQ(largestNumber(a, 2), "210");

    int b[] = {3, 30, 34, 5, 9};
    CHECK_STR_EQ(largestNumber(b, 5), "9534330");

    int c[] = {0, 0};
    CHECK_STR_EQ(largestNumber(c, 2), "0");

    int d[] = {1};
    CHECK_STR_EQ(largestNumber(d, 1), "1");

    int e[] = {999999998, 999999997, 999999999};
    CHECK_STR_EQ(largestNumber(e, 3), "999999999999999998999999997");

    puts("179. Largest Number: OK");
    return 0;
}