#include <stdbool.h>
#include "test_util.h"

char *reverseByType(char *s);

int main(void)
{
    char a[] = "abc!de";
    CHECK_STR_EQ(reverseByType(a), "edc!ba");
    char b[] = "a-b-c";
    CHECK_STR_EQ(reverseByType(b), "c-b-a");
    char c[] = "!!abc";
    CHECK_STR_EQ(reverseByType(c), "!!cba");
    char d[] = "ab1cd2";
    CHECK_STR_EQ(reverseByType(d), "dc2ba1");
    char e[] = "xyz";
    CHECK_STR_EQ(reverseByType(e), "zyx");

    puts("3823. Reverse Letters Then Special Characters in a String: OK");
    return 0;
}