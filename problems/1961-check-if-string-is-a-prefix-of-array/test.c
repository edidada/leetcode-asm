#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

bool isPrefixString(char *s, char **words, int wordsSize);

int main(void)
{
    char s1[] = "iloveleetcode";
    char *w1[] = {"i", "love", "leetcode", "apples"};
    CHECK(isPrefixString(s1, w1, 4));

    char s2[] = "iloveleetcod";
    char *w2[] = {"i", "love", "leetcode", "apples"};
    CHECK(!isPrefixString(s2, w2, 4));

    char s3[] = "applebanana";
    char *w3[] = {"apple", "banana"};
    CHECK(isPrefixString(s3, w3, 2));

    char s4[] = "applebananas";
    char *w4[] = {"apple", "banana"};
    CHECK(!isPrefixString(s4, w4, 2));

    char s5[] = "a";
    char *w5[] = {"a"};
    CHECK(isPrefixString(s5, w5, 1));

    char s6[] = "ab";
    char *w6[] = {"a"};
    CHECK(!isPrefixString(s6, w6, 1));

    puts("1961. Check If String Is a Prefix of Array: OK");
    return 0;
}
