#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

char *tictactoe(int **moves, int movesSize, int *movesColSize);

int main(void)
{
    int m1[5][2] = {{0, 0}, {2, 0}, {1, 1}, {2, 1}, {2, 2}};
    int *p1[5] = {m1[0], m1[1], m1[2], m1[3], m1[4]};
    CHECK_STR_EQ(tictactoe(p1, 5, NULL), "A");

    int m2[6][2] = {{0, 0}, {1, 1}, {0, 1}, {0, 2}, {1, 0}, {2, 0}};
    int *p2[6] = {m2[0], m2[1], m2[2], m2[3], m2[4], m2[5]};
    CHECK_STR_EQ(tictactoe(p2, 6, NULL), "B");

    int m3[9][2] = {{0, 0}, {1, 1}, {2, 0}, {1, 0},
                    {1, 2}, {2, 1}, {0, 1}, {0, 2}, {2, 2}};
    int *p3[9] = {m3[0], m3[1], m3[2], m3[3], m3[4],
                  m3[5], m3[6], m3[7], m3[8]};
    CHECK_STR_EQ(tictactoe(p3, 9, NULL), "Draw");

    int m4[2][2] = {{0, 0}, {1, 1}};
    int *p4[2] = {m4[0], m4[1]};
    CHECK_STR_EQ(tictactoe(p4, 2, NULL), "Pending");

    int m5[5][2] = {{0, 0}, {1, 0}, {0, 1}, {1, 1}, {0, 2}};
    int *p5[5] = {m5[0], m5[1], m5[2], m5[3], m5[4]};
    CHECK_STR_EQ(tictactoe(p5, 5, NULL), "A");

    puts("1275. Find Winner on a Tic Tac Toe Game: OK");
    return 0;
}
