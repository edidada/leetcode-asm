#include <stdio.h>
#include "leetcode.h"
#include "test_util.h"

int main(void) {
    int i1[] = {0, 2};
    char *s1[] = {"a", "cd"};
    char *t1[] = {"eee", "ffff"};
    int i2[] = {0, 2};
    char *s2[] = {"ab", "ec"};
    char *t2[] = {"eee", "ffff"};
    CHECK_STR_EQ(findReplaceString("abcd", i1, 2, s1, 2, t1, 2), "eeebffff");
    CHECK_STR_EQ(findReplaceString("abcd", i2, 2, s2, 2, t2, 2), "eeecd");
    puts("833. Find And Replace in String: OK");
    return 0;
}