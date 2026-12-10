#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int countBalls(int lowLimit, int highLimit);

int main(void)
{
    CHECK_EQ_INT(countBalls(1, 10), 2);
    CHECK_EQ_INT(countBalls(5, 15), 2);
    CHECK_EQ_INT(countBalls(19, 28), 2);
    CHECK_EQ_INT(countBalls(1, 1), 1);
    CHECK_EQ_INT(countBalls(1, 5), 1);
    CHECK_EQ_INT(countBalls(99, 99), 1);
    CHECK_EQ_INT(countBalls(1, 100), 10);
    CHECK_EQ_INT(countBalls(9999, 9999), 1);

    puts("1742. Maximum Number of Balls in a Box: OK");
    return 0;
}
