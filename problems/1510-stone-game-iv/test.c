#include <stdbool.h>
#include "test_util.h"

bool winnerSquareGame(int n);

int main(void)
{
    CHECK(winnerSquareGame(1));
    CHECK(!winnerSquareGame(2));
    CHECK(winnerSquareGame(4));
    CHECK(!winnerSquareGame(7));
    CHECK(!winnerSquareGame(17));
    puts("1510. Stone Game IV: OK");
    return 0;
}
