#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

bool checkString(char *s);

int main(void)
{
    char a[] = "aaabbb";
    CHECK(checkString(a));

    char b[] = "abab";
    CHECK(!checkString(b));

    char c[] = "bbb";
    CHECK(checkString(c));

    char d[] = "aaa";
    CHECK(checkString(d));

    char e[] = "a";
    CHECK(checkString(e));

    char f[] = "ba";
    CHECK(!checkString(f));

    char g[] = "abb";
    CHECK(checkString(g));

    puts("2124. Check if All A's Appears Before All B's: OK");
    return 0;
}
