#include <stdbool.h>
#include "test_util.h"

bool isEscapePossible(int **blocked, int blockedSize, int *blockedColSize,
                      int *source, int sourceSize, int *target, int targetSize);

int main(void)
{
    int b1[2][2] = {{0, 1}, {1, 0}};
    int *p1[2] = {b1[0], b1[1]};
    int c2[2] = {2, 2};
    int s1[2] = {0, 0}, t1[2] = {0, 2};
    CHECK(isEscapePossible(p1, 2, c2, s1, 2, t1, 2) == false);

    int s2[2] = {0, 0}, t2[2] = {0, 1};
    CHECK(isEscapePossible(p1, 0, c2, s2, 2, t2, 2) == true);

    int b3[3][2] = {{691938, 300406}, {710196, 624190}, {858790, 609732}};
    int *p3[3] = {b3[0], b3[1], b3[2]};
    int c3[3] = {2, 2, 2};
    int s3[2] = {0, 0}, t3[2] = {999999, 999999};
    CHECK(isEscapePossible(p3, 3, c3, s3, 2, t3, 2) == true);
    puts("1036. Escape a Large Maze: OK");
    return 0;
}