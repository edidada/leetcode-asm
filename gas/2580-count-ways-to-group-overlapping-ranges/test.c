#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int countWays(int **ranges, int rangesSize, int *rangesColSize);

int main(void)
{
    int a1[] = {6, 10};
    int a2[] = {5, 15};
    int *a[] = {a1, a2};
    int ca[] = {2, 2};
    CHECK_EQ_INT(countWays(a, 2, ca), 2);

    int b1[] = {1, 3};
    int b2[] = {10, 20};
    int b3[] = {2, 5};
    int b4[] = {4, 8};
    int *b[] = {b1, b2, b3, b4};
    int cb[] = {2, 2, 2, 2};
    CHECK_EQ_INT(countWays(b, 4, cb), 4);

    int c1[] = {1, 1};
    int *c[] = {c1};
    int cc[] = {2};
    CHECK_EQ_INT(countWays(c, 1, cc), 2);

    int d1[] = {1, 2};
    int d2[] = {3, 4};
    int *d[] = {d1, d2};
    int cd[] = {2, 2};
    CHECK_EQ_INT(countWays(d, 2, cd), 4);

    puts("2580. Count Ways to Group Overlapping Ranges: OK");
    return 0;
}
