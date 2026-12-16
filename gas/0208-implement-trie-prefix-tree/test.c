#include <stdio.h>
#include "leetcode.h"
#include "test_util.h"

int main(void)
{
    Trie *t = trieCreate();
    trieInsert(t, "apple");
    CHECK_EQ_INT(trieSearch(t, "apple"), 1);
    CHECK_EQ_INT(trieSearch(t, "app"), 0);
    CHECK_EQ_INT(trieStartsWith(t, "app"), 1);
    trieInsert(t, "app");
    CHECK_EQ_INT(trieSearch(t, "app"), 1);
    CHECK_EQ_INT(trieSearch(t, "appl"), 0);
    CHECK_EQ_INT(trieStartsWith(t, "appl"), 1);
    CHECK_EQ_INT(trieStartsWith(t, "b"), 0);

    Trie *t2 = trieCreate();
    CHECK_EQ_INT(trieSearch(t2, "a"), 0);
    trieInsert(t2, "a");
    CHECK_EQ_INT(trieSearch(t2, "a"), 1);
    CHECK_EQ_INT(trieStartsWith(t2, "a"), 1);
    CHECK_EQ_INT(trieSearch(t2, "ab"), 0);

    puts("208. Implement Trie (Prefix Tree): OK");
    return 0;
}