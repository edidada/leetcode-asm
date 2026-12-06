#include <stdbool.h>
#include "test_util.h"

bool divisorGame(int n);

int main(void)
{
    CHECK(divisorGame(2));
    CHECK(!divisorGame(3));
    CHECK(divisorGame(4));
    CHECK(!divisorGame(1));
    CHECK(divisorGame(100));

    puts("1025. Divisor Game: OK");
    return 0;
}
