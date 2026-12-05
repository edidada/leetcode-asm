#include "leetcode.h"
#include "test_util.h"

int main(void)
{
    char a[] = "Hello how are you Contestant";
    CHECK_STR_EQ(truncateSentence(a, 4), "Hello how are you");

    char b[] = "What is the solution to this problem";
    CHECK_STR_EQ(truncateSentence(b, 4), "What is the solution");

    char c[] = "chopper is not a tanuki";
    CHECK_STR_EQ(truncateSentence(c, 5), "chopper is not a tanuki");

    char d[] = "a b c";
    CHECK_STR_EQ(truncateSentence(d, 2), "a b");

    char e[] = "Hello";
    CHECK_STR_EQ(truncateSentence(e, 1), "Hello");

    puts("1816. Truncate Sentence: OK");
    return 0;
}
