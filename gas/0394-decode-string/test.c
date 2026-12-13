#include "leetcode.h"
#include "test_util.h"

int main(void)
{
    CHECK_STR_EQ(decodeString("3[a]2[bc]"), "aaabcbc");
    CHECK_STR_EQ(decodeString("3[a2[c]]"), "accaccacc");
    CHECK_STR_EQ(decodeString("2[abc]3[cd]ef"), "abcabccdcdcdef");
    CHECK_STR_EQ(decodeString("abc3[cd]xyz"), "abccdcdcdxyz");
    CHECK_STR_EQ(decodeString("10[a]"), "aaaaaaaaaa");
    CHECK_STR_EQ(decodeString("2[2[b]]"), "bbbb");
    CHECK_STR_EQ(decodeString("x"), "x");

    puts("394. Decode String: OK");
    return 0;
}