#include "test_util.h"

int minRectanglesToCoverPoints(int **points, int pointsSize, int *pointsColSize, int w);

int main(void)
{
    int cs1[] = {2};
    int *p1[] = {(int[]){2, 1}, (int[]){1, 0}, (int[]){1, 4}, (int[]){1, 8}, (int[]){3, 5}, (int[]){4, 6}};
    CHECK_EQ_INT(minRectanglesToCoverPoints(p1, 6, cs1, 1), 2);

    int *p2[] = {(int[]){0, 0}};
    CHECK_EQ_INT(minRectanglesToCoverPoints(p2, 1, cs1, 5), 1);

    int *p3[] = {(int[]){0, 3}, (int[]){1, 9}, (int[]){9, 0}};
    CHECK_EQ_INT(minRectanglesToCoverPoints(p3, 3, cs1, 10), 1);

    int *p4[] = {(int[]){0, 0}, (int[]){100, 5}};
    CHECK_EQ_INT(minRectanglesToCoverPoints(p4, 2, cs1, 10), 2);

    puts("3111. Minimum Rectangles to Cover Points: OK");
    return 0;
}
