#include "leetcode.h"
#include "test_util.h"

int main(void)
{
    char a[] = "abc";
    char b[] = "ahbgdc";
    CHECK(isSubsequence(a, b));

    char c[] = "axc";
    char d[] = "ahbgdc";
    CHECK(!isSubsequence(c, d));

    char e[] = "";
    char f[] = "abc";
    CHECK(isSubsequence(e, f));

    char g[] = "abc";
    char h[] = "";
    CHECK(!isSubsequence(g, h));

    char i[] = "a";
    char j[] = "a";
    CHECK(isSubsequence(i, j));

    char k[] = "aaaaaa";
    char l[] = "bbaaaa";
    CHECK(!isSubsequence(k, l));

    puts("392. Is Subsequence: OK");
    return 0;
}
