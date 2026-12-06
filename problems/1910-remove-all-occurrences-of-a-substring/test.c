#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

char *removeOccurrences(char *s, char *part);

int main(void)
{
    CHECK_STR_EQ(removeOccurrences("daabcbaabcbc", "abc"), "dab");
    CHECK_STR_EQ(removeOccurrences("axxxxyyyyb", "xy"), "ab");
    CHECK_STR_EQ(removeOccurrences("abc", "abc"), "");
    CHECK_STR_EQ(removeOccurrences("aaaa", "aa"), "");
    CHECK_STR_EQ(removeOccurrences("abcabc", "abc"), "");
    CHECK_STR_EQ(removeOccurrences("a", "b"), "a");
    CHECK_STR_EQ(removeOccurrences("abccba", "cc"), "abba");

    puts("1910. Remove All Occurrences of a Substring: OK");
    return 0;
}
