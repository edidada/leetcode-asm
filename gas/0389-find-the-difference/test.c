#include "leetcode.h"
#include "test_util.h"

int main(void)
{
    char a[] = "abcd";
    char b[] = "abcde";
    CHECK_EQ_INT(findTheDifference(a, b), 'e');

    char c[] = "";
    char d[] = "y";
    CHECK_EQ_INT(findTheDifference(c, d), 'y');

    char e[] = "a";
    char f[] = "aa";
    CHECK_EQ_INT(findTheDifference(e, f), 'a');

    char g[] = "aeiou";
    char h[] = "aeiouu";
    CHECK_EQ_INT(findTheDifference(g, h), 'u');

    puts("389. Find the Difference: OK");
    return 0;
}
