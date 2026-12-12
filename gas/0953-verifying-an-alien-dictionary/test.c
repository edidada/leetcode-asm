#include "test_util.h"

int isAlienSorted(char **words, int wordsSize, char *order);

int main(void)
{
    char *w1[] = {"hello", "leetcode"};
    CHECK_EQ_INT(isAlienSorted(w1, 2, "hlabcdefgijkmnopqrstuvwxyz"), 1);
    char *w2[] = {"word", "world", "row"};
    CHECK_EQ_INT(isAlienSorted(w2, 3, "worldabcefghijkmnpqstuvxyz"), 0);
    char *w3[] = {"apple", "app"};
    CHECK_EQ_INT(isAlienSorted(w3, 2, "abcdefghijklmnopqrstuvwxyz"), 0);
    char *w4[] = {"z", "a"};
    CHECK_EQ_INT(isAlienSorted(w4, 2, "zyxwvutsrqponmlkjihgfedcba"), 1);
    puts("953. Verifying an Alien Dictionary: OK");
    return 0;
}