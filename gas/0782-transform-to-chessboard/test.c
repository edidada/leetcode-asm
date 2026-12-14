#include <stdio.h>
#include "leetcode.h"
#include "test_util.h"

int main(void)
{
    int a0[] = {0, 1};
    int a1[] = {1, 0};
    int *b1[2] = {a0, a1};
    int c1[2] = {2, 2};
    CHECK_EQ_INT(movesToChessboard(b1, 2, c1), 0);

    int e0[] = {0, 1, 1, 0};
    int e1[] = {0, 1, 1, 0};
    int e2[] = {1, 0, 0, 1};
    int e3[] = {1, 0, 0, 1};
    int *b2[4] = {e0, e1, e2, e3};
    int c2[4] = {4, 4, 4, 4};
    CHECK_EQ_INT(movesToChessboard(b2, 4, c2), 2);

    int f0[] = {0, 0};
    int f1[] = {0, 0};
    int *b3[2] = {f0, f1};
    CHECK_EQ_INT(movesToChessboard(b3, 2, c1), -1);

    int g0[] = {1, 0};
    int g1[] = {0, 1};
    int *b4[2] = {g0, g1};
    CHECK_EQ_INT(movesToChessboard(b4, 2, c1), 0);
    puts("782. Transform to Chessboard: OK");
    return 0;
}