#include "test_util.h"

int minimumFlips(int n);

int main(void)
{
    CHECK_EQ_INT(minimumFlips(7), 0);
    CHECK_EQ_INT(minimumFlips(10), 4);
    CHECK_EQ_INT(minimumFlips(1), 0);

    puts("3750. Minimum Flips to Make Binary String Equal to Reverse: OK");
    return 0;
}
