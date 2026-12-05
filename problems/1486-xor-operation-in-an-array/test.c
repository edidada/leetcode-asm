#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int xorOperation(int n, int start);

int main(void)
{
    CHECK_EQ_INT(xorOperation(5, 0), 8);
    CHECK_EQ_INT(xorOperation(4, 3), 8);
    CHECK_EQ_INT(xorOperation(1, 7), 7);
    CHECK_EQ_INT(xorOperation(10, 5), 2);
    CHECK_EQ_INT(xorOperation(2, 0), 2);
    CHECK_EQ_INT(xorOperation(3, 2), 0);

    puts("1486. XOR Operation in an Array: OK");
    return 0;
}
