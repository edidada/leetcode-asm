#include "leetcode.h"
#include "test_util.h"

char *licenseKeyFormatting(char *s, int k);

int main(void)
{
    char a[] = "5F3Z-2e-9-w";
    CHECK_STR_EQ(licenseKeyFormatting(a, 4), "5F3Z-2E9W");

    char b[] = "2-5g-3-J";
    CHECK_STR_EQ(licenseKeyFormatting(b, 2), "2-5G-3J");

    char c[] = "---";
    CHECK_STR_EQ(licenseKeyFormatting(c, 3), "");

    char d[] = "a0001";
    CHECK_STR_EQ(licenseKeyFormatting(d, 4), "A-0001");

    char e[] = "a-a-a";
    CHECK_STR_EQ(licenseKeyFormatting(e, 1), "A-A-A");

    puts("482. License Key Formatting: OK");
    return 0;
}
