#include "leetcode.h"
#include "test_util.h"

char *similarRGB(char *color);

int main(void)
{
    CHECK_STR_EQ(similarRGB("#09f166"), "#11ee66");
    CHECK_STR_EQ(similarRGB("#ffffff"), "#ffffff");
    CHECK_STR_EQ(similarRGB("#000000"), "#000000");
    CHECK_STR_EQ(similarRGB("#123456"), "#113355");
    CHECK_STR_EQ(similarRGB("#ABCDEF"), "#aabbcc");

    puts("800. Similar RGB Color: OK");
    return 0;
}
