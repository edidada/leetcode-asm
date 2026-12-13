#include "test_util.h"

char *findLongestWord(char *s, char **dictionary, int dictionarySize);

int main(void)
{
    {
        char s[] = "abpcplea";
        char *d[] = {"ale", "apple", "monkey", "plea"};
        CHECK_STR_EQ(findLongestWord(s, d, 4), "apple");
    }
    {
        char s[] = "abpcplea";
        char *d[] = {"a", "b", "c"};
        CHECK_STR_EQ(findLongestWord(s, d, 3), "a");
    }
    {
        char s[] = "aaa";
        char *d[] = {"zzz"};
        CHECK_STR_EQ(findLongestWord(s, d, 1), "");
    }

    puts("524. Longest Word in Dictionary through Deleting: OK");
    return 0;
}