#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

char *longestWord(char **words, int wordsSize);

int main(void)
{
    char *a1[] = {"w", "wo", "wor", "worl", "world"};
    CHECK_STR_EQ(longestWord(a1, 5), "world");

    char *a2[] = {"a", "banana", "app", "appl", "ap", "apply", "apple"};
    CHECK_STR_EQ(longestWord(a2, 7), "apple");

    char *a3[] = {"ab", "bc", "abc"};
    CHECK_STR_EQ(longestWord(a3, 3), "");

    char *a4[] = {"a"};
    CHECK_STR_EQ(longestWord(a4, 1), "a");

    char *a5[] = {"a", "b"};
    CHECK_STR_EQ(longestWord(a5, 2), "a");

    char *a6[] = {"abc", "ab", "a"};
    CHECK_STR_EQ(longestWord(a6, 3), "abc");

    char *a7[] = {"abc", "abcd", "ab", "a"};
    CHECK_STR_EQ(longestWord(a7, 4), "abcd");

    puts("1858. Longest Word With All Prefixes: OK");
    return 0;
}
