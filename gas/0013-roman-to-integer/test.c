#include "leetcode.h"
#include "test_util.h"

int main(void)
{
    char a[] = "III";
    char b[] = "IV";
    char c[] = "IX";
    char d[] = "LVIII";
    char e[] = "MCMXCIV";
    char f[] = "XL";
    char g[] = "CM";
    char h[] = "MMMCMXCIX";
    char i[] = "I";

    CHECK_EQ_INT(romanToInt(a), 3);
    CHECK_EQ_INT(romanToInt(b), 4);
    CHECK_EQ_INT(romanToInt(c), 9);
    CHECK_EQ_INT(romanToInt(d), 58);
    CHECK_EQ_INT(romanToInt(e), 1994);
    CHECK_EQ_INT(romanToInt(f), 40);
    CHECK_EQ_INT(romanToInt(g), 900);
    CHECK_EQ_INT(romanToInt(h), 3999);
    CHECK_EQ_INT(romanToInt(i), 1);

    puts("13. Roman to Integer: OK");
    return 0;
}
