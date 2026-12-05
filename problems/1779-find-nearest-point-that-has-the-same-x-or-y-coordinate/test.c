#include <stdbool.h>
#include <stdint.h>

#include "test_util.h"

int nearestValidPoint(int x, int y, int **points, int pointsSize,
                      int *pointsColSize);

int main(void)
{
    int r1[] = {1, 2};
    int r2[] = {3, 1};
    int r3[] = {2, 4};
    int r4[] = {2, 3};
    int r5[] = {4, 4};
    int *points1[] = {r1, r2, r3, r4, r5};
    int cols1[] = {2, 2, 2, 2, 2};
    CHECK_EQ_INT(nearestValidPoint(3, 4, points1, 5, cols1), 2);

    int s1[] = {3, 4};
    int *points2[] = {s1};
    int cols2[] = {2};
    CHECK_EQ_INT(nearestValidPoint(3, 4, points2, 1, cols2), 0);

    int t1[] = {2, 3};
    int *points3[] = {t1};
    int cols3[] = {2};
    CHECK_EQ_INT(nearestValidPoint(3, 4, points3, 1, cols3), -1);

    int u1[] = {1, 1};
    int u2[] = {1, 6};
    int u3[] = {5, 1};
    int *points4[] = {u1, u2, u3};
    int cols4[] = {2, 2, 2};
    CHECK_EQ_INT(nearestValidPoint(1, 3, points4, 3, cols4), 0);

    int v1[] = {2, 0};
    int v2[] = {0, 2};
    int *points5[] = {v1, v2};
    int cols5[] = {2, 2};
    CHECK_EQ_INT(nearestValidPoint(0, 0, points5, 2, cols5), 0);

    int w1[] = {-5, 7};
    int w2[] = {10, 7};
    int w3[] = {3, 11};
    int *points6[] = {w1, w2, w3};
    int cols6[] = {2, 2, 2};
    CHECK_EQ_INT(nearestValidPoint(0, 7, points6, 3, cols6), 0);

    int z1[] = {5, 5};
    int *points7[] = {z1};
    int cols7[] = {2};
    CHECK_EQ_INT(nearestValidPoint(5, 5, points7, 1, cols7), 0);

    puts("1779. Find Nearest Point That Has the Same X or Y Coordinate: OK");
    return 0;
}
