#include "leetcode.h"
#include "test_util.h"

static int g_pick;

int guess(int num);

int main(void)
{
    g_pick = 6;
    CHECK_EQ_INT(guessNumber(10), 6);

    g_pick = 1;
    CHECK_EQ_INT(guessNumber(1), 1);

    g_pick = 999;
    CHECK_EQ_INT(guessNumber(1000), 999);

    g_pick = 1702766719;
    CHECK_EQ_INT(guessNumber(2126753390), 1702766719);

    puts("374. Guess Number Higher or Lower: OK");
    return 0;
}

int guess(int num)
{
    if (num > g_pick)
        return -1;
    if (num < g_pick)
        return 1;
    return 0;
}