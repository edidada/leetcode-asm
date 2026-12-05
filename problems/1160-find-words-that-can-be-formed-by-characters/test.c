#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int countCharacters(char **words, int wordsSize, char *chars);

int main(void)
{
    char *w1[] = {"cat", "bt", "hat", "tree"};
    CHECK_EQ_INT(countCharacters(w1, 4, "atach"), 6);

    char *w2[] = {"hello", "world", "leetcode"};
    CHECK_EQ_INT(countCharacters(w2, 3, "welldonehoneyr"), 10);

    char *w3[] = {"a"};
    CHECK_EQ_INT(countCharacters(w3, 1, "b"), 0);

    char *w4[] = {"abc", "def"};
    CHECK_EQ_INT(countCharacters(w4, 2, "abcdef"), 6);

    char *w5[] = {"aab"};
    CHECK_EQ_INT(countCharacters(w5, 1, "ab"), 0);

    char *w6[] = {"z", "zz"};
    CHECK_EQ_INT(countCharacters(w6, 2, "zz"), 3);

    puts("1160. Find Words That Can Be Formed by Characters: OK");
    return 0;
}
