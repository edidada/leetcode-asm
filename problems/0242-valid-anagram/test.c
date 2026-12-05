#include "leetcode.h"
#include "test_util.h"

int main(void)
{
    char a[] = "anagram";
    char b[] = "nagaram";
    CHECK(isAnagram(a, b));

    char c[] = "rat";
    char d[] = "car";
    CHECK(!isAnagram(c, d));

    char e[] = "";
    char f[] = "";
    CHECK(isAnagram(e, f));

    char g[] = "a";
    char h[] = "";
    CHECK(!isAnagram(g, h));

    char i[] = "ab";
    char j[] = "ba";
    CHECK(isAnagram(i, j));

    char k[] = "aacc";
    char l[] = "ccac";
    CHECK(!isAnagram(k, l));

    puts("242. Valid Anagram: OK");
    return 0;
}
