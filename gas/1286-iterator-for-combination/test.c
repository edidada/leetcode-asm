#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include "leetcode.h"
#include "test_util.h"

int main(void)
{
    CombinationIterator *it = combinationIteratorCreate("abc", 2);
    const char *e1[3] = {"ab", "ac", "bc"};
    for (int i = 0; i < 3; i++) {
        CHECK_EQ_INT(combinationIteratorHasNext(it), 1);
        char *s = combinationIteratorNext(it);
        CHECK(s != NULL && strcmp(s, e1[i]) == 0);
        free(s);
    }
    CHECK_EQ_INT(combinationIteratorHasNext(it), 0);

    /* k = 1 */
    CombinationIterator *it2 = combinationIteratorCreate("abcd", 1);
    const char *e2[4] = {"a", "b", "c", "d"};
    for (int i = 0; i < 4; i++) {
        CHECK_EQ_INT(combinationIteratorHasNext(it2), 1);
        char *s = combinationIteratorNext(it2);
        CHECK(strcmp(s, e2[i]) == 0);
        free(s);
    }
    CHECK_EQ_INT(combinationIteratorHasNext(it2), 0);

    /* k = n：只有一个组合 */
    CombinationIterator *it3 = combinationIteratorCreate("xyz", 3);
    CHECK_EQ_INT(combinationIteratorHasNext(it3), 1);
    char *s3 = combinationIteratorNext(it3);
    CHECK(strcmp(s3, "xyz") == 0);
    free(s3);
    CHECK_EQ_INT(combinationIteratorHasNext(it3), 0);

    /* 5 选 2 共 10 个 */
    CombinationIterator *it4 = combinationIteratorCreate("abcde", 2);
    const char *e4[10] = {"ab", "ac", "ad", "ae", "bc", "bd", "be", "cd", "ce", "de"};
    for (int i = 0; i < 10; i++) {
        CHECK_EQ_INT(combinationIteratorHasNext(it4), 1);
        char *s = combinationIteratorNext(it4);
        CHECK(strcmp(s, e4[i]) == 0);
        free(s);
    }
    CHECK_EQ_INT(combinationIteratorHasNext(it4), 0);

    puts("1286. Iterator for Combination: OK");
    return 0;
}