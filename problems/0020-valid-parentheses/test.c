#include "leetcode.h"
#include "test_util.h"

int main(void)
{
    char a[] = "()";
    char b[] = "()[]{}";
    char c[] = "(]";
    char d[] = "([)]";
    char e[] = "{[]}";
    char f[] = "";
    char g[] = "((((((((((()))))))))))";
    char h[] = "((((";
    char i[] = "]";

    CHECK(isValid(a));
    CHECK(isValid(b));
    CHECK(!isValid(c));
    CHECK(!isValid(d));
    CHECK(isValid(e));
    CHECK(isValid(f));
    CHECK(isValid(g));
    CHECK(!isValid(h));
    CHECK(!isValid(i));

    puts("20. Valid Parentheses: OK");
    return 0;
}
