#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int makeTheIntegerZero(int num1, int num2);

int main(void)
{
    CHECK_EQ_INT(makeTheIntegerZero(3, -2), 3);
    CHECK_EQ_INT(makeTheIntegerZero(5, 7), -1);
    CHECK_EQ_INT(makeTheIntegerZero(2, 1), 1);
    CHECK_EQ_INT(makeTheIntegerZero(1, 1), -1);
    CHECK_EQ_INT(makeTheIntegerZero(1, -1), 1);

    puts("2749. Minimum Operations to Make the Integer Zero: OK");
    return 0;
}
