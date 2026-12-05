#include "leetcode.h"
#include "test_util.h"

int main(void)
{
    CHECK(checkPerfectNumber(28));
    CHECK(!checkPerfectNumber(7));
    CHECK(checkPerfectNumber(6));
    CHECK(!checkPerfectNumber(1));
    CHECK(!checkPerfectNumber(0));
    CHECK(checkPerfectNumber(496));
    CHECK(!checkPerfectNumber(8128 + 1));

    puts("507. Perfect Number: OK");
    return 0;
}
