#include <stdbool.h>
#include "test_util.h"

bool completePrime(int num);

int main(void)
{
    CHECK(completePrime(23) == true);
    CHECK(completePrime(39) == false);
    CHECK(completePrime(7) == true);
    CHECK(completePrime(1) == false);
    CHECK(completePrime(2) == true);
    CHECK(completePrime(33) == false);
    CHECK(completePrime(237) == false);

    puts("3765. Complete Prime Number: OK");
    return 0;
}