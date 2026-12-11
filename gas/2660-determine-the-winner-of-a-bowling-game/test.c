#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int isWinner(int *player1, int player1Size, int *player2, int player2Size);

int main(void)
{
    int a1[] = {4, 5, 6};
    int b1[] = {4, 5, 6};
    CHECK_EQ_INT(isWinner(a1, 3, b1, 3), 0);

    int a2[] = {10, 2, 2};
    int b2[] = {2, 2, 2};
    CHECK_EQ_INT(isWinner(a2, 3, b2, 3), 1);

    int a3[] = {2, 2, 2};
    int b3[] = {10, 2, 2};
    CHECK_EQ_INT(isWinner(a3, 3, b3, 3), 2);

    int a4[] = {10, 10, 10};
    int b4[] = {10, 10, 10};
    CHECK_EQ_INT(isWinner(a4, 3, b4, 3), 0);

    int a5[] = {1, 1, 1, 10, 1};
    int b5[] = {1, 1, 1, 1, 1};
    CHECK_EQ_INT(isWinner(a5, 5, b5, 5), 1);

    int a6[] = {10, 0, 5};
    int b6[] = {9, 9, 1};
    CHECK_EQ_INT(isWinner(a6, 3, b6, 3), 1);

    int a7[] = {3, 5, 10, 7};
    int b7[] = {2, 2, 2, 2};
    CHECK_EQ_INT(isWinner(a7, 4, b7, 4), 1);

    puts("2660. Determine the Winner of a Bowling Game: OK");
    return 0;
}
