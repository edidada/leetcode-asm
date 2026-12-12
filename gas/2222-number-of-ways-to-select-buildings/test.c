#include "test_util.h"

long long numberOfWays(char *s);

int main(void)
{
    CHECK_EQ_INT(numberOfWays("001101"), 6);
    CHECK_EQ_INT(numberOfWays("11100"), 0);
    CHECK_EQ_INT(numberOfWays("010"), 1);
    CHECK_EQ_INT(numberOfWays("101"), 1);
    puts("2222. Number of Ways to Select Buildings: OK");
    return 0;
}
