#include <stdbool.h>
#include <stdint.h>

#include "test_util.h"

int concatenatedBinary(int n);

int main(void)
{
    CHECK_EQ_INT(concatenatedBinary(1), 1);
    CHECK_EQ_INT(concatenatedBinary(3), 27);
    CHECK_EQ_INT(concatenatedBinary(4), 220);
    CHECK_EQ_INT(concatenatedBinary(12), 505379714);

    puts("1680. Concatenation of Consecutive Binary Numbers: OK");
    return 0;
}
