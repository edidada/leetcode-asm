#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int *longestCommonPrefix(char **words, int wordsSize, int *returnSize);

int main(void)
{
    int size = 0;

    char *w1[] = {"jump", "run", "run", "jump", "run"};
    int *r1 = longestCommonPrefix(w1, 5, &size);
    int e1[] = {3, 0, 0, 3, 3};
    CHECK_EQ_INT(size, 5);
    CHECK_INT_ARRAY(r1, e1, 5);

    char *w2[] = {"dog", "racer", "car"};
    int *r2 = longestCommonPrefix(w2, 3, &size);
    int e2[] = {0, 0, 0};
    CHECK_EQ_INT(size, 3);
    CHECK_INT_ARRAY(r2, e2, 3);

    char *w3[] = {"abc", "abd", "xyz", "abf"};
    int *r3 = longestCommonPrefix(w3, 4, &size);
    int e3[] = {0, 0, 2, 2};
    CHECK_EQ_INT(size, 4);
    CHECK_INT_ARRAY(r3, e3, 4);

    char *w4[] = {"a"};
    int *r4 = longestCommonPrefix(w4, 1, &size);
    int e4[] = {0};
    CHECK_EQ_INT(size, 1);
    CHECK_INT_ARRAY(r4, e4, 1);

    puts("3598. Longest Common Prefix Between Adjacent Strings After Removals: OK");
    return 0;
}
