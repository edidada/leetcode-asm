#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int distinctIntegers(int n);

int main(void)
{
    CHECK_EQ_INT(distinctIntegers(1), 1);
    CHECK_EQ_INT(distinctIntegers(2), 1);
    CHECK_EQ_INT(distinctIntegers(3), 2);
    CHECK_EQ_INT(distinctIntegers(5), 4);
    CHECK_EQ_INT(distinctIntegers(10), 9);
    CHECK_EQ_INT(distinctIntegers(100), 99);

    puts("2549. Count Distinct Numbers on Board: OK");
    return 0;
}
