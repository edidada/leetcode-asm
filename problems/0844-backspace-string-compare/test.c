#include "leetcode.h"
#include "test_util.h"

int main(void)
{
    char a1[] = "ab#c";
    char b1[] = "ad#c";
    CHECK(backspaceCompare(a1, b1));

    char a2[] = "ab##";
    char b2[] = "c#d#";
    CHECK(backspaceCompare(a2, b2));

    char a3[] = "a#c";
    char b3[] = "b";
    CHECK(!backspaceCompare(a3, b3));

    char a4[] = "a##c";
    char b4[] = "#a#c";
    CHECK(backspaceCompare(a4, b4));

    char a5[] = "xywrrmp";
    char b5[] = "xywrrmu#p";
    CHECK(backspaceCompare(a5, b5));

    char a6[] = "####";
    char b6[] = "";
    CHECK(backspaceCompare(a6, b6));

    puts("844. Backspace String Compare: OK");
    return 0;
}
