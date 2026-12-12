#include "test_util.h"

int knightDialer(int n);

int main(void)
{
    CHECK_EQ_INT(knightDialer(1), 10);
    CHECK_EQ_INT(knightDialer(2), 20);
    CHECK_EQ_INT(knightDialer(3), 46);
    CHECK_EQ_INT(knightDialer(4), 104);
    puts("935. Knight Dialer: OK");
    return 0;
}