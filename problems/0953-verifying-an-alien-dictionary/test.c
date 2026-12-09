#include <stdbool.h>
#include "test_util.h"

bool isAlienSorted(char **words, int wordsSize, char *order);

int main(void)
{
    char *w1[] = {"hello", "leetcode"};
    CHECK(isAlienSorted(w1, 2, "hlabcdefgijkmnopqrstuvwxyz"));

    char *w2[] = {"word", "world", "row"};
    CHECK(!isAlienSorted(w2, 3, "worldabcefghijkmnpqstuvxyz"));

    char *w3[] = {"apple", "app"};
    CHECK(!isAlienSorted(w3, 2, "abcdefghijklmnopqrstuvwxyz"));

    char *w4[] = {"app", "apple"};
    CHECK(isAlienSorted(w4, 2, "abcdefghijklmnopqrstuvwxyz"));

    puts("953. Verifying an Alien Dictionary: OK");
    return 0;
}