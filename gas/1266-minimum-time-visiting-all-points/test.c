#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int minTimeToVisitAllPoints(int **points, int pointsSize, int *pointsColSize);

static int run_case(int pts[][2], int n)
{
    int *ptrs[16];
    int cols[16];
    for (int i = 0; i < n; ++i) {
        ptrs[i] = pts[i];
        cols[i] = 2;
    }
    return minTimeToVisitAllPoints(ptrs, n, cols);
}

int main(void)
{
    int p1[][2] = {{1, 1}, {3, 4}, {-1, 0}};
    CHECK_EQ_INT(run_case(p1, 3), 7);

    int p2[][2] = {{3, 2}, {-2, 2}};
    CHECK_EQ_INT(run_case(p2, 2), 5);

    int p3[][2] = {{0, 0}};
    CHECK_EQ_INT(run_case(p3, 1), 0);

    int p4[][2] = {{0, 0}, {1, 0}, {2, 0}, {3, 0}};
    CHECK_EQ_INT(run_case(p4, 4), 3);

    int p5[][2] = {{0, 0}, {0, 5}, {0, 10}};
    CHECK_EQ_INT(run_case(p5, 3), 10);

    int p6[][2] = {{-5, -5}, {5, 5}};
    CHECK_EQ_INT(run_case(p6, 2), 10);

    int p7[][2] = {{1, 1}, {1, 1}, {2, 2}};
    CHECK_EQ_INT(run_case(p7, 3), 1);

    puts("1266. Minimum Time Visiting All Points: OK");
    return 0;
}
