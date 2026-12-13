#include <stdbool.h>
#include "test_util.h"

bool detectCapitalUse(char *word);

int main(void)
{
    {
        char s[] = "USA";
        CHECK(detectCapitalUse(s) == true);
    }
    {
        char s[] = "FlaG";
        CHECK(detectCapitalUse(s) == false);
    }
    {
        char s[] = "leetcode";
        CHECK(detectCapitalUse(s) == true);
    }
    {
        char s[] = "Google";
        CHECK(detectCapitalUse(s) == true);
    }
    {
        char s[] = "g";
        CHECK(detectCapitalUse(s) == true);
    }
    {
        char s[] = "aaaaA";
        CHECK(detectCapitalUse(s) == false);
    }

    puts("520. Detect Capital: OK");
    return 0;
}