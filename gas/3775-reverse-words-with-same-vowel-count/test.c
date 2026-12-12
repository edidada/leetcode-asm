#include <stdbool.h>
#include "test_util.h"

char *reverseWords(char *s);

int main(void)
{
    char a[] = "cat and mice";
    CHECK_STR_EQ(reverseWords(a), "cat dna mice");
    char b[] = "book is nice";
    CHECK_STR_EQ(reverseWords(b), "book is ecin");
    char c[] = "banana healthy";
    CHECK_STR_EQ(reverseWords(c), "banana healthy");
    char d[] = "a b";
    CHECK_STR_EQ(reverseWords(d), "a b");
    char e[] = "aeiou bcdfg";
    CHECK_STR_EQ(reverseWords(e), "aeiou bcdfg");

    puts("3775. Reverse Words With Same Vowel Count: OK");
    return 0;
}