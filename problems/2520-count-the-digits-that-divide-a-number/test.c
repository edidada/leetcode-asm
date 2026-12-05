#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int countDigits(int num);

int main(void)
{
    CHECK_EQ_INT(countDigits(7), 1);
    CHECK_EQ_INT(countDigits(121), 2);
    CHECK_EQ_INT(countDigits(1248), 4);
    CHECK_EQ_INT(countDigits(10), 1);
    CHECK_EQ_INT(countDigits(11), 2);
    CHECK_EQ_INT(countDigits(999), 3);
    CHECK_EQ_INT(countDigits(2520), 3);
    CHECK_EQ_INT(countDigits(1), 1);

    puts("2520. Count the Digits That Divide a Number: OK");
    return 0;
}
