#include <stdbool.h>
#include "test_util.h"

bool validTicTacToe(char **board, int boardSize, int *boardColSize);

int main(void)
{
    char *b1[3] = {"XOX", "OXO", "XOX"};
    int cs[1] = {3};
    CHECK_EQ_INT(validTicTacToe(b1, 3, cs), 1);

    char *b2[3] = {"O  ", "   ", "   "};
    CHECK_EQ_INT(validTicTacToe(b2, 3, cs), 0);

    char *b3[3] = {"XXX", "   ", "   "};
    CHECK_EQ_INT(validTicTacToe(b3, 3, cs), 0);

    char *b4[3] = {"XXX", "OOO", "   "};
    CHECK_EQ_INT(validTicTacToe(b4, 3, cs), 0);

    char *b5[3] = {"XOX", "OOX", "XOO"};
    CHECK_EQ_INT(validTicTacToe(b5, 3, cs), 0);

    char *b6[3] = {"X  ", "   ", "   "};
    CHECK_EQ_INT(validTicTacToe(b6, 3, cs), 1);

    char *b7[3] = {"OOX", "OOX", "XXX"};
    CHECK_EQ_INT(validTicTacToe(b7, 3, cs), 1);

    char *b8[3] = {"XOX", "OXO", "OXX"};
    CHECK_EQ_INT(validTicTacToe(b8, 3, cs), 1);

    puts("794. Valid Tic-Tac-Toe State: OK");
    return 0;
}