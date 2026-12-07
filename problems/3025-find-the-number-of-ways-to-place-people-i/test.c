#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int numberOfPairs(int **points, int pointsSize, int *pointsColSize);

int main(void)
{
    int p1[][2] = {{1, 1}, {2, 2}, {3, 3}};
    int *pts1[] = {p1[0], p1[1], p1[2]};
    int c1[] = {2, 2, 2};
    CHECK_EQ_INT(numberOfPairs(pts1, 3, c1), 0);

    int p2[][2] = {{6, 2}, {4, 4}, {2, 6}};
    int *pts2[] = {p2[0], p2[1], p2[2]};
    int c2[] = {2, 2, 2};
    CHECK_EQ_INT(numberOfPairs(pts2, 3, c2), 2);

    int p3[][2] = {{3, 1}, {1, 3}, {1, 1}};
    int *pts3[] = {p3[0], p3[1], p3[2]};
    int c3[] = {2, 2, 2};
    CHECK_EQ_INT(numberOfPairs(pts3, 3, c3), 2);

    int p4[][2] = {{1, 1}, {2, 3}, {3, 2}};
    int *pts4[] = {p4[0], p4[1], p4[2]};
    int c4[] = {2, 2, 2};
    CHECK_EQ_INT(numberOfPairs(pts4, 3, c4), 1);

    puts("3025. Find the Number of Ways to Place People I: OK");
    return 0;
}
