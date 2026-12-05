#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

bool isSameAfterReversals(int num);

int main(void)
{
    CHECK(isSameAfterReversals(526));
    CHECK(!isSameAfterReversals(1800));
    CHECK(isSameAfterReversals(0));
    CHECK(isSameAfterReversals(1));
    CHECK(isSameAfterReversals(10) == false);
    CHECK(isSameAfterReversals(11));
    CHECK(isSameAfterReversals(1000000) == false);
    CHECK(isSameAfterReversals(12345));
    CHECK(!isSameAfterReversals(120));

    puts("2119. A Number After a Double Reversal: OK");
    return 0;
}
