#include "test_util.h"

int minDominoRotations(int *tops, int topsSize, int *bottoms, int bottomsSize);

int main(void)
{
    int t1[6] = {2, 1, 2, 4, 2, 2};
    int b1[6] = {5, 2, 6, 2, 3, 2};
    CHECK_EQ_INT(minDominoRotations(t1, 6, b1, 6), 2);
    int t2[5] = {3, 5, 1, 2, 3};
    int b2[5] = {3, 6, 3, 3, 4};
    CHECK_EQ_INT(minDominoRotations(t2, 5, b2, 5), -1);
    int t3[2] = {1, 2};
    int b3[2] = {2, 1};
    CHECK_EQ_INT(minDominoRotations(t3, 2, b3, 2), 1);
    puts("1007. Minimum Domino Rotations For Equal Row: OK");
    return 0;
}