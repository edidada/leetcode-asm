#include "test_util.h"

int minCostConnectPoints(int **points, int pointsSize, int *pointsColSize);

int main(void)
{
    int a0[] = {0, 0}, a1[] = {2, 2}, a2[] = {3, 10}, a3[] = {5, 2}, a4[] = {7, 0};
    int *p1[] = {a0, a1, a2, a3, a4};
    int c1[] = {2, 2, 2, 2, 2};
    CHECK_EQ_INT(minCostConnectPoints(p1, 5, c1), 20);

    int b0[] = {3, 12}, b1[] = {-2, 5}, b2[] = {-4, 1};
    int *p2[] = {b0, b1, b2};
    int c2[] = {2, 2, 2};
    CHECK_EQ_INT(minCostConnectPoints(p2, 3, c2), 18);

    int d0[] = {0, 0}, d1[] = {1, 1}, d2[] = {1, 0}, d3[] = {2, 1};
    int *p3[] = {d0, d1, d2, d3};
    int c3[] = {2, 2, 2, 2};
    CHECK_EQ_INT(minCostConnectPoints(p3, 4, c3), 3);

    puts("1584. Min Cost to Connect All Points: OK");
    return 0;
}
