#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

char *getEncryptedString(char *s, int k);

int main(void)
{
    CHECK_STR_EQ(getEncryptedString("dart", 3), "tdar");
    CHECK_STR_EQ(getEncryptedString("aaa", 1), "aaa");
    CHECK_STR_EQ(getEncryptedString("abcd", 2), "cdab");
    CHECK_STR_EQ(getEncryptedString("abc", 4), "bca");

    puts("3210. Find the Encrypted String: OK");
    return 0;
}
