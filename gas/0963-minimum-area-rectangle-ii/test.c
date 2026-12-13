#include <stdio.h>
#include <math.h>
#include "leetcode.h"
#include "test_util.h"

static void near(double a, double b) {
    double d = a - b;
    if (d < 0) d = -d;
    CHECK(d < 1e-6);
}

int main(void) {
    int p1[4][2] = {{1,2},{2,1},{1,0},{0,1}};
    int *a1[4] = {p1[0], p1[1], p1[2], p1[3]};
    int c1[4] = {2,2,2,2};
    int p2[3][2] = {{0,1},{2,1},{1,1}};
    int *a2[3] = {p2[0], p2[1], p2[2]};
    int c2[3] = {2,2,2};
    int p3[3][2] = {{1,1},{1,3},{3,1}};
    int *a3[3] = {p3[0], p3[1], p3[2]};
    int c3[3] = {2,2,2};
    near(minAreaFreeRect(a1, 4, c1), 2.0);
    near(minAreaFreeRect(a2, 3, c2), 0.0);
    near(minAreaFreeRect(a3, 3, c3), 4.0);
    puts("963. Minimum Area Rectangle II: OK");
    return 0;
}