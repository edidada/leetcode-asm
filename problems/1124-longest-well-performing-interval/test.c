#include "test_util.h"

int longestWPI(int *hours, int n);

int main(void)
{
    int a[12] = {9, 9, 6, 0, 6, 6, 9};
    CHECK_EQ_INT(longestWPI(a, 7), 3);

    int b[3] = {6, 6, 6};
    CHECK_EQ_INT(longestWPI(b, 3), 0);

    int c[6] = {9, 9, 9, 6, 9, 9};
    CHECK_EQ_INT(longestWPI(c, 6), 6);

    int d[1] = {9};
    CHECK_EQ_INT(longestWPI(d, 1), 1);
    puts("1124. Longest Well-Performing Interval: OK");
    return 0;
}