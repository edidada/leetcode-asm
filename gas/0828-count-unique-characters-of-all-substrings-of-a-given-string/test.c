#include "leetcode.h"
#include "test_util.h"

int uniqueLetterString(char *s);

int main(void)
{
    CHECK_EQ_INT(uniqueLetterString("ABC"), 10);
    CHECK_EQ_INT(uniqueLetterString("ABA"), 8);
    CHECK_EQ_INT(uniqueLetterString("LEETCODE"), 92);
    CHECK_EQ_INT(uniqueLetterString("A"), 1);

    puts("828. Count Unique Characters of All Substrings: OK");
    return 0;
}
