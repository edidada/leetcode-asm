#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int splitNum(int num);

int main(void)
{
    CHECK_EQ_INT(splitNum(4325), 59);
    CHECK_EQ_INT(splitNum(687), 75);
    CHECK_EQ_INT(splitNum(123), 15);
    CHECK_EQ_INT(splitNum(1), 1);
    CHECK_EQ_INT(splitNum(10), 1);

    puts("2578. Split With Minimum Sum: OK");
    return 0;
}
