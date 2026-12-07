#include "leetcode.h"
#include "test_util.h"

int eliminationGame(int n);

int main(void)
{
    CHECK_EQ_INT(eliminationGame(1), 1);
    CHECK_EQ_INT(eliminationGame(6), 4);
    CHECK_EQ_INT(eliminationGame(9), 6);
    CHECK_EQ_INT(eliminationGame(1000000000), 534765398);

    puts("390. Elimination Game: OK");
    return 0;
}
