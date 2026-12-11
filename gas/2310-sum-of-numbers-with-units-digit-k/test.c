#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int minimumNumbers(int num, int k);

int main(void)
{
    CHECK_EQ_INT(minimumNumbers(58, 9), 2);
    CHECK_EQ_INT(minimumNumbers(37, 2), -1);
    CHECK_EQ_INT(minimumNumbers(0, 7), 0);
    CHECK_EQ_INT(minimumNumbers(1, 1), 1);
    CHECK_EQ_INT(minimumNumbers(10, 0), 1);
    CHECK_EQ_INT(minimumNumbers(11, 0), -1);
    CHECK_EQ_INT(minimumNumbers(20, 0), 1);
    CHECK_EQ_INT(minimumNumbers(2, 9), -1);
    CHECK_EQ_INT(minimumNumbers(12, 1), 2);

    puts("2310. Sum of Numbers With Units Digit K: OK");
    return 0;
}
