#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int getLeastFrequentDigit(int n);

int main(void)
{
    CHECK_EQ_INT(getLeastFrequentDigit(155), 1);
    CHECK_EQ_INT(getLeastFrequentDigit(102), 0);
    CHECK_EQ_INT(getLeastFrequentDigit(22233), 3);
    CHECK_EQ_INT(getLeastFrequentDigit(7), 7);
    CHECK_EQ_INT(getLeastFrequentDigit(1000), 1);
    CHECK_EQ_INT(getLeastFrequentDigit(1112), 2);

    puts("3663. Find the Least Frequent Digit: OK");
    return 0;
}
