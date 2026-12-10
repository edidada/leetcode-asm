#include "test_util.h"

int countCharacters(char **words, int n, char *chars);

int main(void)
{
    char *w1[4] = {"cat", "bt", "hat", "tree"};
    CHECK_EQ_INT(countCharacters(w1, 4, "atach"), 6);

    char *w2[3] = {"hello", "world", "leetcode"};
    CHECK_EQ_INT(countCharacters(w2, 3, "welldonehoneyr"), 10);

    char *w3[1] = {"a"};
    CHECK_EQ_INT(countCharacters(w3, 1, "b"), 0);
    puts("1160. Find Words That Can Be Formed by Characters: OK");
    return 0;
}