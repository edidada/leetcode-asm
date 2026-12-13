#include <stdio.h>
#include <string.h>
#include "leetcode.h"
#include "test_util.h"

int main(void) {
    int n = 0;
    char *w1[] = {"cat","cats","catsdogcats","dog","dogcatsdog","hippopotamuses","rat","ratcatdogcat"};
    char **r1 = findAllConcatenatedWordsInADict(w1, 8, &n);
    CHECK_EQ_INT(n, 3);
    CHECK_STR_EQ(r1[0], "catsdogcats");
    CHECK_STR_EQ(r1[1], "dogcatsdog");
    CHECK_STR_EQ(r1[2], "ratcatdogcat");

    char *w2[] = {"cat","dog","catdog"};
    char **r2 = findAllConcatenatedWordsInADict(w2, 3, &n);
    CHECK_EQ_INT(n, 1);
    CHECK_STR_EQ(r2[0], "catdog");

    char *w3[] = {"a","b","ab"};
    char **r3 = findAllConcatenatedWordsInADict(w3, 3, &n);
    CHECK_EQ_INT(n, 1);
    CHECK_STR_EQ(r3[0], "ab");

    char *w4[] = {"a"};
    findAllConcatenatedWordsInADict(w4, 1, &n);
    CHECK_EQ_INT(n, 0);

    puts("472. Concatenated Words: OK");
    return 0;
}