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

    puts("3461. Check if Digits Are Equal in String After Operations I: OK");
    return 0;
}
