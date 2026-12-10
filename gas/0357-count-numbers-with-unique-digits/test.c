#include "leetcode.h"
#include "test_util.h"

int countNumbersWithUniqueDigits(int n);

int main(void)
{
    CHECK_EQ_INT(countNumbersWithUniqueDigits(0), 1);
    CHECK_EQ_INT(countNumbersWithUniqueDigits(1), 10);
    CHECK_EQ_INT(countNumbersWithUniqueDigits(2), 91);
    CHECK_EQ_INT(countNumbersWithUniqueDigits(3), 739);
    CHECK_EQ_INT(countNumbersWithUniqueDigits(4), 5275);
    CHECK_EQ_INT(countNumbersWithUniqueDigits(10), 8877691);
    CHECK_EQ_INT(countNumbersWithUniqueDigits(11), 8877691);

    puts("357. Count Numbers with Unique Digits: OK");
    return 0;
}
