#include "test_util.h"

char *intToRoman(int num);

static void ref_roman(int num, char *out)
{
    static const int vals[] = {1000, 900, 500, 400, 100, 90, 50, 40, 10, 9, 5, 4, 1};
    static const char *syms[] = {"M", "CM", "D", "CD", "C", "XC", "L", "XL",
                                 "X", "IX", "V", "IV", "I"};
    int o = 0;
    for (int i = 0; i < 13; i++) {
        while (num >= vals[i]) {
            num -= vals[i];
            for (const char *p = syms[i]; *p; p++) {
                out[o++] = *p;
            }
        }
    }
    out[o] = '\0';
}

int main(void)
{
    CHECK_STR_EQ(intToRoman(3), "III");
    CHECK_STR_EQ(intToRoman(4), "IV");
    CHECK_STR_EQ(intToRoman(9), "IX");
    CHECK_STR_EQ(intToRoman(58), "LVIII");
    CHECK_STR_EQ(intToRoman(1994), "MCMXCIV");
    CHECK_STR_EQ(intToRoman(3999), "MMMCMXCIX");
    CHECK_STR_EQ(intToRoman(1), "I");

    char expect[32];
    for (int v = 1; v <= 3999; v++) {
        ref_roman(v, expect);
        CHECK_STR_EQ(intToRoman(v), expect);
    }

    puts("12. Integer to Roman: OK");
    return 0;
}
