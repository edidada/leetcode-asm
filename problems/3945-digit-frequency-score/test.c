#include <stdbool.h>
#include "test_util.h"

int digitFrequencyScore(int n);

int main(void)
{
    CHECK_EQ_INT(digitFrequencyScore(122), 5);
    CHECK_EQ_INT(digitFrequencyScore(7), 7);
    CHECK_EQ_INT(digitFrequencyScore(1000), 1);
    CHECK_EQ_INT(digitFrequencyScore(99), 18);
    CHECK_EQ_INT(digitFrequencyScore(123), 6);

    puts("3945. Digit Frequency Score: OK");
    return 0;
}