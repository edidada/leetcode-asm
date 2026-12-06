#include "test_util.h"

int minFlips(int n);

int main(void)
{
    CHECK_EQ_INT(minFlips(7), 0);
    CHECK_EQ_INT(minFlips(10), 4);
    CHECK_EQ_INT(minFlips(1), 0);
    CHECK_EQ_INT(minFlips(2), 2);

    puts("3750. Minimum Number of Flips to Reverse Binary String: OK");
    return 0;
}
