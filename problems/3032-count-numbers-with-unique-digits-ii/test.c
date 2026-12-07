#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int numberCount(int a, int b);

int main(void)
{
    CHECK_EQ_INT(numberCount(1, 20), 19);
    CHECK_EQ_INT(numberCount(9, 19), 10);
    CHECK_EQ_INT(numberCount(80, 120), 27);
    CHECK_EQ_INT(numberCount(1, 9), 9);
    CHECK_EQ_INT(numberCount(100, 100), 0);
    CHECK_EQ_INT(numberCount(11, 11), 0);

    puts("3032. Count Numbers With Unique Digits II: OK");
    return 0;
}
