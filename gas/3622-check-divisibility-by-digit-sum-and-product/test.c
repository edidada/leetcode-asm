#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

bool checkDivisibility(int n);

int main(void)
{
    CHECK(checkDivisibility(99));
    CHECK(checkDivisibility(10));
    CHECK(checkDivisibility(100));
    CHECK(!checkDivisibility(23));
    CHECK(!checkDivisibility(12));
    CHECK(!checkDivisibility(1));

    puts("3622. Check Divisibility by Digit Sum and Product: OK");
    return 0;
}
