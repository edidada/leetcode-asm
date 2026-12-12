#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

char *stringHash(char *s, int k);

int main(void)
{
    char a[] = "abcd";
    CHECK_STR_EQ(stringHash(a, 2), "bf");

    char b[] = "mxz";
    CHECK_STR_EQ(stringHash(b, 3), "i");

    char c[] = "mxz";
    CHECK_STR_EQ(stringHash(c, 1), "mxz");

    char d[] = "aaaa";
    CHECK_STR_EQ(stringHash(d, 2), "aa");

    char e[] = "hello";
    CHECK_STR_EQ(stringHash(e, 5), "v");

    char f[] = "abc";
    CHECK_STR_EQ(stringHash(f, 1), "abc");

    char g[] = "zzzzzz";
    CHECK_STR_EQ(stringHash(g, 3), "xx");

    puts("3271. Hash Divided String: OK");
    return 0;
}
