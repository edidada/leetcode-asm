#include "leetcode.h"
#include "test_util.h"

bool checkPerfectNumber(int num);

int main(void)
{
    CHECK(checkPerfectNumber(6));
    CHECK(checkPerfectNumber(28));
    CHECK(checkPerfectNumber(496));
    CHECK(checkPerfectNumber(8128));
    CHECK(!checkPerfectNumber(2));
    CHECK(!checkPerfectNumber(1));
    CHECK(!checkPerfectNumber(100000000));

    puts("507. Perfect Number: OK");
    return 0;
}
