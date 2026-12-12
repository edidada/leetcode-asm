#include <stdbool.h>
#include <string.h>
#include "test_util.h"

char *decryptMessage(char *s);

int main(void)
{
    char a[] = "abc#1";
    CHECK_STR_EQ(decryptMessage(a), "zab");

    char b[] = "az#2 bcd#27";
    CHECK_STR_EQ(decryptMessage(b), "yx abc");

    char c[] = "za#1";
    CHECK_STR_EQ(decryptMessage(c), "yz");

    char d[] = "hello#5 world#26";
    CHECK_STR_EQ(decryptMessage(d), "czggj world");

    char e[] = "a#1000000000";
    CHECK_STR_EQ(decryptMessage(e), "o");

    char f[] = "a#26 b#52 c#1";
    CHECK_STR_EQ(decryptMessage(f), "a b b");

    puts("4131. Decrypt the Message: OK");
    return 0;
}
