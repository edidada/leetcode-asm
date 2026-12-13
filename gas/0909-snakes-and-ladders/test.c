#include "leetcode.h"
#include "test_util.h"

int snakesAndLadders(int **board, int boardSize, int *boardColSize);

int main(void)
{
    int r1[] = {-1, -1, -1, -1, -1, -1};
    int *b1[] = {r1, r1, r1, r1, r1, r1};
    int c1[] = {6, 6, 6, 6, 6, 6};
    CHECK_EQ_INT(snakesAndLadders(b1, 6, c1), 4);

    int a1[] = {-1, -1}, a2[] = {-1, 3};
    int *b2[] = {a1, a2};
    int c2[] = {2, 2};
    CHECK_EQ_INT(snakesAndLadders(b2, 2, c2), 1);

    int d1[] = {1, 1, -1}, d2[] = {1, 1, 1}, d3[] = {-1, 1, 1};
    int *b3[] = {d1, d2, d3};
    int c3[] = {3, 3, 3};
    CHECK_EQ_INT(snakesAndLadders(b3, 3, c3), -1);

    puts("909. Snakes and Ladders: OK");
    return 0;
}