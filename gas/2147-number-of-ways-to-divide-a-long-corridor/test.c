#include "test_util.h"

int numberOfWays(char *corridor);

int main(void)
{
    CHECK_EQ_INT(numberOfWays("SSPPSPS"), 3);
    CHECK_EQ_INT(numberOfWays("PPSPSP"), 1);
    CHECK_EQ_INT(numberOfWays("S"), 0);
    CHECK_EQ_INT(numberOfWays("PPPPP"), 0);
    CHECK_EQ_INT(numberOfWays("SSPPSS"), 3);
    puts("2147. Number of Ways to Divide a Long Corridor: OK");
    return 0;
}
