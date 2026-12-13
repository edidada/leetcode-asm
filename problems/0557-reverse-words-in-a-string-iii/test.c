#include "leetcode.h"
#include "test_util.h"

char *reverseWords(char *s);

int main(void)
{
    char a[] = "Let's take LeetCode contest";
    CHECK_STR_EQ(reverseWords(a), "s'teL ekat edoCteeL tsetnoc");

    char b[] = "God Ding";
    CHECK_STR_EQ(reverseWords(b), "doG gniD");

    char c[] = "a";
    CHECK_STR_EQ(reverseWords(c), "a");

    char d[] = "ab cd";
    CHECK_STR_EQ(reverseWords(d), "ba dc");

    puts("557. Reverse Words in a String III: OK");
    return 0;
}
