#include "leetcode.h"
#include "test_util.h"

int main(void)
{
    char *d1[] = {"cat", "bat", "rat"};
    CHECK_STR_EQ(replaceWords(d1, 3, "the cattle was rattled by the battery"),
                 "the cat was rat by the bat");

    char *d2[] = {"a", "b", "c"};
    CHECK_STR_EQ(replaceWords(d2, 3, "aadsfasf absbs bbab cadsfafs"),
                 "a a b c");

    char *d3[] = {"ac", "ab"};
    CHECK_STR_EQ(replaceWords(d3, 2, "abc"), "ac");

    puts("648. Replace Words: OK");
    return 0;
}