#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

bool checkPowersOfThree(int n);

int main(void)
{
    CHECK(checkPowersOfThree(12));
    CHECK(checkPowersOfThree(91));
    CHECK(!checkPowersOfThree(21));
    CHECK(checkPowersOfThree(1));
    CHECK(!checkPowersOfThree(2));
    CHECK(checkPowersOfThree(3));
    CHECK(checkPowersOfThree(9));
    CHECK(!checkPowersOfThree(10));
    CHECK(checkPowersOfThree(0));

    puts("1780. Check if Number is a Sum of Powers of Three: OK");
    return 0;
}
