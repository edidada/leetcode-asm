#include "test_util.h"

int countBattleships(char **board, int boardSize, int *boardColSize);

int main(void)
{
    {
        char r0[] = "X..X";
        char r1[] = "...X";
        char r2[] = "...X";
        char *b[] = {r0, r1, r2};
        int c[] = {4, 4, 4};
        CHECK_EQ_INT(countBattleships(b, 3, c), 2);
    }
    {
        char r0[] = "X.X";
        char r1[] = ".X.";
        char r2[] = "X.X";
        char *b[] = {r0, r1, r2};
        int c[] = {3, 3, 3};
        CHECK_EQ_INT(countBattleships(b, 3, c), 5);
    }
    {
        char r0[] = "...";
        char *b[] = {r0};
        int c[] = {3};
        CHECK_EQ_INT(countBattleships(b, 1, c), 0);
    }

    puts("419. Battleships in a Board: OK");
    return 0;
}