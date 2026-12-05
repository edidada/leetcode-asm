#include "leetcode.h"
#include "test_util.h"

int main(void)
{
    char a[] = "Hello World";
    CHECK_EQ_INT(lengthOfLastWord(a), 5);

    char b[] = "   fly me   to   the moon  ";
    CHECK_EQ_INT(lengthOfLastWord(b), 4);

    char c[] = "luffy is still joyboy";
    CHECK_EQ_INT(lengthOfLastWord(c), 6);

    char d[] = "a";
    CHECK_EQ_INT(lengthOfLastWord(d), 1);

    char e[] = "a ";
    CHECK_EQ_INT(lengthOfLastWord(e), 1);

    char f[] = "day";
    CHECK_EQ_INT(lengthOfLastWord(f), 3);

    puts("58. Length of Last Word: OK");
    return 0;
}
