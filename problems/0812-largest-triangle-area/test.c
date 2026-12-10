#include <stdbool.h>
#include "test_util.h"

double largestTriangleArea(int **points, int pointsSize, int *pointsColSize);

int main(void)
{
    int p0[2] = {0, 0}, p1[2] = {0, 1}, p2[2] = {1, 0}, p3[2] = {0, 2}, p4[2] = {2, 0};
    int *pts[5] = {p0, p1, p2, p3, p4};
    int cs[1] = {2};
    double a = largestTriangleArea(pts, 5, cs);
    CHECK(a > 1.99 && a < 2.01);
    puts("812. Largest Triangle Area: OK");
    return 0;
}