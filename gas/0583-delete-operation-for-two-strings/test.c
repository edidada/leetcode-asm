#include "leetcode.h"
#include "test_util.h"

int main(void)
{
    CHECK_EQ_INT(minDistance583("sea", "eat"), 2);
    CHECK_EQ_INT(minDistance583("leetcode", "etco"), 4);
    CHECK_EQ_INT(minDistance583("abc", "abc"), 0);
    CHECK_EQ_INT(minDistance583("abc", ""), 3);
    CHECK_EQ_INT(minDistance583("", "xyz"), 3);
    CHECK_EQ_INT(minDistance583("a", "b"), 2);
    CHECK_EQ_INT(minDistance583("intention", "execution"), 8);

    puts("583. Delete Operation for Two Strings: OK");
    return 0;
}
