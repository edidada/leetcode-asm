#include "test_util.h"

char *licenseKeyFormatting(char *s, int k);

int main(void)
{
    char b1[] = "5F3Z-2e-9-w";
    CHECK_STR_EQ(licenseKeyFormatting(b1, 4), "5F3Z-2E9W");

    char b2[] = "2-5g-3-J";
    CHECK_STR_EQ(licenseKeyFormatting(b2, 2), "2-5G-3J");

    char b3[] = "---";
    CHECK_STR_EQ(licenseKeyFormatting(b3, 3), "");

    char b4[] = "a-a-a-a";
    CHECK_STR_EQ(licenseKeyFormatting(b4, 2), "AA-AA");

    puts("482. License Key Formatting: OK");
    return 0;
}
