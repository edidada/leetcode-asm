#include "leetcode.h"
#include "test_util.h"

int main(void)
{
    CHECK_EQ_INT(getMoneyAmount(1), 0);
    CHECK_EQ_INT(getMoneyAmount(2), 1);
    CHECK_EQ_INT(getMoneyAmount(3), 2);
    CHECK_EQ_INT(getMoneyAmount(4), 4);
    CHECK_EQ_INT(getMoneyAmount(10), 16);
    CHECK_EQ_INT(getMoneyAmount(20), 49);

    puts("375. Guess Number Higher or Lower II: OK");
    return 0;
}