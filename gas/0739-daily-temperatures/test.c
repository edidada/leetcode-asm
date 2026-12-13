#include "leetcode.h"
#include "test_util.h"

int *dailyTemperatures(int *temperatures, int temperaturesSize, int *returnSize);

int main(void)
{
    int a[] = {73, 74, 75, 71, 69, 72, 76, 73};
    int ea[] = {1, 1, 4, 2, 1, 1, 0, 0};
    int n = 0;
    int *r = dailyTemperatures(a, 8, &n);
    CHECK_EQ_INT(n, 8);
    CHECK_INT_ARRAY(r, ea, 8);

    int b[] = {30, 40, 50, 60};
    int eb[] = {1, 1, 1, 0};
    r = dailyTemperatures(b, 4, &n);
    CHECK_INT_ARRAY(r, eb, 4);

    int c[] = {30, 60, 90};
    int ec[] = {1, 1, 0};
    r = dailyTemperatures(c, 3, &n);
    CHECK_INT_ARRAY(r, ec, 3);

    puts("739. Daily Temperatures: OK");
    return 0;
}