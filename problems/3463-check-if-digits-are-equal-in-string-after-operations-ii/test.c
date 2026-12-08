#include <stdbool.h>
#include <stdint.h>

#include "test_util.h"

bool hasSameDigits(char *s);

int main(void)
{
    CHECK(hasSameDigits("3902"));
    CHECK(!hasSameDigits("34789"));
    CHECK(hasSameDigits("2222"));
    CHECK(!hasSameDigits("1234"));
    CHECK(hasSameDigits("11"));
    CHECK(!hasSameDigits("10"));
    CHECK(!hasSameDigits("123"));
    CHECK(hasSameDigits("111"));
    CHECK(hasSameDigits("1111111111"));
    CHECK(!hasSameDigits("1234567890"));

    puts("3463. Check if Digits Are Equal in String After Operations II: OK");
    return 0;
}
