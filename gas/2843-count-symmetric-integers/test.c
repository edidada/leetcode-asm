#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int countSymmetricIntegers(int low, int high);

int main(void)
{
    CHECK_EQ_INT(countSymmetricIntegers(1, 100), 9);
    CHECK_EQ_INT(countSymmetricIntegers(1200, 1230), 4);
    CHECK_EQ_INT(countSymmetricIntegers(1, 9), 0);
    CHECK_EQ_INT(countSymmetricIntegers(10, 99), 9);
    CHECK_EQ_INT(countSymmetricIntegers(100, 999), 0);
    CHECK_EQ_INT(countSymmetricIntegers(1000, 10000), 615);

    puts("2843. Count Symmetric Integers: OK");
    return 0;
}
