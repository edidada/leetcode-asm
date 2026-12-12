#include "leetcode.h"
#include "test_util.h"
#include <string.h>

char *reverseWords(char *s);

int main(void)
{
    char a[] = "the sky is blue";
    CHECK_STR_EQ(reverseWords(a), "blue is sky the");

    char b[] = "  hello world  ";
    CHECK_STR_EQ(reverseWords(b), "world hello");

    char c[] = "a good   example";
    CHECK_STR_EQ(reverseWords(c), "example good a");

    char d[] = "single";
    CHECK_STR_EQ(reverseWords(d), "single");

    puts("151. Reverse Words in a String: OK");
    return 0;
}