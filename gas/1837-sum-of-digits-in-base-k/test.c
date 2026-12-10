#include <stdbool.h>
#include <stdint.h>

#include "test_util.h"

int sumBase(int n, int k);

int main(void)
{
    CHECK_EQ_INT(sumBase(34, 6), 9);
    CHECK_EQ_INT(sumBase(10, 10), 1);
    CHECK_EQ_INT(sumBase(42, 2), 3);
    CHECK_EQ_INT(sumBase(7, 2), 3);
    CHECK_EQ_INT(sumBase(100, 10), 1);
    CHECK_EQ_INT(sumBase(0, 10), 0);
    CHECK_EQ_INT(sumBase(255, 2), 8);
    CHECK_EQ_INT(sumBase(1000, 8), 13);
    CHECK_EQ_INT(sumBase(5, 5), 1);
    CHECK_EQ_INT(sumBase(999, 10), 27);
    CHECK_EQ_INT(sumBase(100, 7), 4);
    CHECK_EQ_INT(sumBase(63, 2), 6);

    puts("1837. Sum of Digits in Base K: OK");
    return 0;
}
