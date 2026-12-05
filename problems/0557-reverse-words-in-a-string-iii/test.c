#include "leetcode.h"
#include "test_util.h"

int main(void)
{
    char a[] = "Let's take LeetCode contest";
    CHECK_STR_EQ(reverseWords(a), "s'teL ekat edoCteeL tsetnoc");

    char b[] = "God Ding";
    CHECK_STR_EQ(reverseWords(b), "doG gniD");

    char c[] = "a";
    CHECK_STR_EQ(reverseWords(c), "a");

    char d[] = "ab cd ef";
    CHECK_STR_EQ(reverseWords(d), "ba dc fe");

    char e[] = "  hello   world  ";
    CHECK_STR_EQ(reverseWords(e), "  olleh   dlrow  ");

    puts("557. Reverse Words in a String III: OK");
    return 0;
}
