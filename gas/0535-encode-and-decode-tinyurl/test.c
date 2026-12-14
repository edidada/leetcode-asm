#include <stdio.h>
#include "leetcode.h"
#include "test_util.h"

int main(void)
{
    const char *u1 = "https://leetcode.com/problems/design-tinyurl";
    const char *u2 = "http://www.example.org/a/b?x=1&y=2";
    char *s1 = encode((char *)u1);
    char *s2 = encode((char *)u2);
    CHECK(s1 != NULL && s2 != NULL);
    char *d1 = decode(s1);
    char *d2 = decode(s2);
    CHECK_STR_EQ(d1, (char *)u1);
    CHECK_STR_EQ(d2, (char *)u2);
    puts("535. Encode and Decode TinyURL: OK");
    return 0;
}
