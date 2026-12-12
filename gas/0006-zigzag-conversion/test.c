#include "test_util.h"

char *convert(char *s, int numRows);

int main(void)
{
    CHECK_STR_EQ(convert("PAYPALISHIRING", 3), "PAHNAPLSIIGYIR");
    CHECK_STR_EQ(convert("PAYPALISHIRING", 4), "PINALSIGYAHRPI");
    CHECK_STR_EQ(convert("A", 1), "A");
    CHECK_STR_EQ(convert("AB", 1), "AB");
    CHECK_STR_EQ(convert("AB", 5), "AB");
    CHECK_STR_EQ(convert("ABC", 2), "ACB");
    CHECK_STR_EQ(convert("ABCD", 3), "ABDC");

    static char big[1001];
    for (int i = 0; i < 1000; i++) {
        big[i] = (char)('a' + i % 26);
    }
    char *r = convert(big, 7);
    CHECK_EQ_INT((int)strlen(r), 1000);

    puts("6. Zigzag Conversion: OK");
    return 0;
}
