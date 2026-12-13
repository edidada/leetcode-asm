#include "leetcode.h"
#include "test_util.h"

int minRefuelStops(int target, int startFuel, int **stations, int stationsSize,
                   int *stationsColSize);

int main(void)
{
    CHECK_EQ_INT(minRefuelStops(1, 1, NULL, 0, NULL), 0);

    int a1[] = {10, 100};
    int *s1[] = {a1};
    int c1[] = {2};
    CHECK_EQ_INT(minRefuelStops(100, 1, s1, 1, c1), -1);

    int b1[] = {10, 60}, b2[] = {20, 30}, b3[] = {30, 30}, b4[] = {60, 40};
    int *s2[] = {b1, b2, b3, b4};
    int c2[] = {2, 2, 2, 2};
    CHECK_EQ_INT(minRefuelStops(100, 10, s2, 4, c2), 2);

    int d1[] = {25, 25}, d2[] = {50, 50};
    int *s3[] = {d1, d2};
    int c3[] = {2, 2};
    CHECK_EQ_INT(minRefuelStops(100, 50, s3, 2, c3), 1);

    puts("871. Minimum Number of Refueling Stops: OK");
    return 0;
}