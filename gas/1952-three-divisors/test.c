#include <stdbool.h>
#include <stdint.h>

#include "test_util.h"

bool isThree(int n);

int main(void)
{
    CHECK(isThree(2) == false);
    CHECK(isThree(4) == true);
    CHECK(isThree(9) == true);
    CHECK(isThree(12) == false);
    CHECK(isThree(1) == false);
    CHECK(isThree(25) == true);
    CHECK(isThree(28) == false);
    CHECK(isThree(49) == true);
    CHECK(isThree(100) == false);

    puts("1952. Three Divisors: OK");
    return 0;
}
