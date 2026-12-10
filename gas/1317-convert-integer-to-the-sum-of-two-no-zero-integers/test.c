#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int *getNoZeroIntegers(int n, int *returnSize);

static bool no_zero(int value)
{
    while (value > 0) {
        if (value % 10 == 0)
            return false;
        value /= 10;
    }
    return true;
}

static void check_case(int n)
{
    int return_size = -1;
    int *result = getNoZeroIntegers(n, &return_size);
    CHECK_EQ_INT(return_size, 2);
    CHECK(result[0] > 0);
    CHECK(result[1] > 0);
    CHECK_EQ_INT(result[0] + result[1], n);
    CHECK(no_zero(result[0]));
    CHECK(no_zero(result[1]));
}

int main(void)
{
    check_case(2);
    check_case(3);
    check_case(11);
    check_case(19);
    check_case(69);
    check_case(1010);
    check_case(10000);

    int return_size = -1;
    int *result = getNoZeroIntegers(11, &return_size);
    CHECK_EQ_INT(return_size, 2);
    CHECK_EQ_INT(result[0], 2);
    CHECK_EQ_INT(result[1], 9);

    puts("1317. Convert Integer to the Sum of Two No-Zero Integers: OK");
    return 0;
}
