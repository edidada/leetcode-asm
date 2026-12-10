#include <stdbool.h>
#include "test_util.h"

int slidingPuzzle(int **board, int boardSize, int *boardColSize);

int main(void)
{
    int a0[3] = {1,2,3};
    int a1[3] = {4,0,5};
    int *b1[2] = {a0, a1};
    int cs[1] = {3};
    CHECK_EQ_INT(slidingPuzzle(b1, 2, cs), 1);

    int c0[3] = {1,2,3};
    int c1[3] = {4,5,0};
    int *b2[2] = {c0, c1};
    CHECK_EQ_INT(slidingPuzzle(b2, 2, cs), 0);

    int d0[3] = {1,2,3};
    int d1[3] = {5,4,0};
    int *b3[2] = {d0, d1};
    CHECK_EQ_INT(slidingPuzzle(b3, 2, cs), -1);

    int e0[3] = {4,1,2};
    int e1[3] = {5,0,3};
    int *b4[2] = {e0, e1};
    CHECK_EQ_INT(slidingPuzzle(b4, 2, cs), 5);

    puts("773. Sliding Puzzle: OK");
    return 0;
}