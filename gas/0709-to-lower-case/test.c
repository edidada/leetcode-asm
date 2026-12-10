#include "leetcode.h"
#include "test_util.h"

int main(void)
{
    char a[] = "Hello";
    CHECK_STR_EQ(toLowerCase(a), "hello");

    char b[] = "here";
    CHECK_STR_EQ(toLowerCase(b), "here");

    char c[] = "LOVELY";
    CHECK_STR_EQ(toLowerCase(c), "lovely");

    char d[] = "";
    CHECK_STR_EQ(toLowerCase(d), "");

    char e[] = "A1 B2 Z9";
    CHECK_STR_EQ(toLowerCase(e), "a1 b2 z9");

    puts("709. To Lower Case: OK");
    return 0;
}
