#include "test_util.h"

char *reverseWords557(char *s);

int main(void)
{
    {
        char s[] = "Let's take LeetCode contest";
        CHECK_STR_EQ(reverseWords557(s), "s'teL ekat edoCteeL tsetnoc");
    }
    {
        char s[] = "God Ding";
        CHECK_STR_EQ(reverseWords557(s), "doG gniD");
    }
    {
        char s[] = "a";
        CHECK_STR_EQ(reverseWords557(s), "a");
    }

    puts("557. Reverse Words in a String III: OK");
    return 0;
}