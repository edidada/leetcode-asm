#include <stdbool.h>
#include "test_util.h"

int sumOfGoodIntegers(int n, int k);

int main(void)
{
    CHECK_EQ_INT(sumOfGoodIntegers(2, 3), 10);
    CHECK_EQ_INT(sumOfGoodIntegers(1, 1), 2);
    CHECK_EQ_INT(sumOfGoodIntegers(3, 2), 4);
    CHECK_EQ_INT(sumOfGoodIntegers(8, 1), 7);
    CHECK_EQ_INT(sumOfGoodIntegers(4, 0), 0);

    puts("3954. Sum of Compatible Numbers in Range I: OK");
    return 0;
}