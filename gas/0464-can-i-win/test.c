#include "leetcode.h"
#include "test_util.h"

int canIWin(int maxChoosableInteger, int desiredTotal);

int main(void)
{
    CHECK_EQ_INT(canIWin(10, 11), 0);
    CHECK_EQ_INT(canIWin(10, 0), 1);
    CHECK_EQ_INT(canIWin(10, 1), 1);
    CHECK_EQ_INT(canIWin(5, 50), 0);
    CHECK_EQ_INT(canIWin(20, 210), 0);
    CHECK_EQ_INT(canIWin(4, 6), 1);
    puts("464. Can I Win: OK");
    return 0;
}