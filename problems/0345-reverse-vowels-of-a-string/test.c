#include "leetcode.h"
#include "test_util.h"

int main(void)
{
    char a[] = "hello";
    CHECK_STR_EQ(reverseVowels(a), "holle");

    char b[] = "leetcode";
    CHECK_STR_EQ(reverseVowels(b), "leotcede");

    char c[] = "aA";
    CHECK_STR_EQ(reverseVowels(c), "Aa");

    char d[] = "bcdfg";
    CHECK_STR_EQ(reverseVowels(d), "bcdfg");

    char e[] = "aeiou";
    CHECK_STR_EQ(reverseVowels(e), "uoiea");

    puts("345. Reverse Vowels of a String: OK");
    return 0;
}
