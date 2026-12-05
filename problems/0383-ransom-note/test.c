#include "leetcode.h"
#include "test_util.h"

int main(void)
{
    char a[] = "a";
    char b[] = "b";
    CHECK(!canConstruct(a, b));

    char c[] = "aa";
    char d[] = "ab";
    CHECK(!canConstruct(c, d));

    char e[] = "aa";
    char f[] = "aab";
    CHECK(canConstruct(e, f));

    char g[] = "";
    char h[] = "";
    CHECK(canConstruct(g, h));

    char i[] = "abc";
    char j[] = "cba";
    CHECK(canConstruct(i, j));

    char k[] = "aab";
    char l[] = "baa";
    CHECK(canConstruct(k, l));

    puts("383. Ransom Note: OK");
    return 0;
}
