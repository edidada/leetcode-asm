#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

char *winningPlayer(int x, int y);

int main(void)
{
    CHECK_STR_EQ(winningPlayer(2, 7), "Alice");
    CHECK_STR_EQ(winningPlayer(4, 11), "Bob");
    CHECK_STR_EQ(winningPlayer(1, 4), "Alice");
    CHECK_STR_EQ(winningPlayer(0, 0), "Bob");
    CHECK_STR_EQ(winningPlayer(10, 0), "Bob");

    puts("3222. Find the Winning Player in Coin Game: OK");
    return 0;
}
