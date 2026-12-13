#include "leetcode.h"
#include "test_util.h"

char *longestWord(char **words, int wordsSize);

int main(void)
{
    char *w1[] = {"w", "wo", "wor", "worl", "world"};
    CHECK_STR_EQ(longestWord(w1, 5), "world");

    char *w2[] = {"a", "banana", "app", "appl", "ap", "apply", "apple"};
    CHECK_STR_EQ(longestWord(w2, 7), "apple");

    char *w3[] = {"ab", "bc", "abc"};
    CHECK_STR_EQ(longestWord(w3, 3), "");

    puts("720. Longest Word in Dictionary: OK");
    return 0;
}