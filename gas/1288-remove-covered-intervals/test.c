#include "test_util.h"

int removeCoveredIntervals(int **intervals, int intervalsSize, int *intervalsColSize);

int main(void)
{
    int a[3][2] = {{1, 4}, {3, 6}, {2, 8}};
    int *ra[3] = {a[0], a[1], a[2]};
    int c1 = 2;
    CHECK_EQ_INT(removeCoveredIntervals(ra, 3, &c1), 2);

    int b[2][2] = {{1, 4}, {2, 3}};
    int *rb[2] = {b[0], b[1]};
    int c2 = 2;
    CHECK_EQ_INT(removeCoveredIntervals(rb, 2, &c2), 1);

    int d[3][2] = {{3, 10}, {4, 10}, {5, 11}};
    int *rd[3] = {d[0], d[1], d[2]};
    int c3 = 2;
    CHECK_EQ_INT(removeCoveredIntervals(rd, 3, &c3), 2);

    int e[3][2] = {{1, 2}, {1, 4}, {3, 4}};
    int *re[3] = {e[0], e[1], e[2]};
    int c4 = 2;
    CHECK_EQ_INT(removeCoveredIntervals(re, 3, &c4), 1);
    puts("1288. Remove Covered Intervals: OK");
    return 0;
}