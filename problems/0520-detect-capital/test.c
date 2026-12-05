#include "leetcode.h"
#include "test_util.h"

int main(void)
{
    char a[] = "USA";
    CHECK(detectCapitalUse(a));

    char b[] = "FlaG";
    CHECK(!detectCapitalUse(b));

    char c[] = "leetcode";
    CHECK(detectCapitalUse(c));

    char d[] = "Google";
    CHECK(detectCapitalUse(d));

    char e[] = "g";
    CHECK(detectCapitalUse(e));

    char f[] = "G";
    CHECK(detectCapitalUse(f));

    char g[] = "FlaG";
    CHECK(!detectCapitalUse(g));

    puts("520. Detect Capital: OK");
    return 0;
}
