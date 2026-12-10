#include <stdbool.h>
#include "test_util.h"

int reachNumber(int target);

int main(void)
{
    CHECK_EQ_INT(reachNumber(2), 3);
    CHECK_EQ_INT(reachNumber(3), 2);
    CHECK_EQ_INT(reachNumber(0), 0);
    CHECK_EQ_INT(reachNumber(1), 1);
    CHECK_EQ_INT(reachNumber(-4), 3);
    CHECK_EQ_INT(reachNumber(1000000000), 44723);

    puts("754. Reach a Number: OK");
    return 0;
}