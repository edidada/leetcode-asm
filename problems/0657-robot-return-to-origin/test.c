#include "leetcode.h"
#include "test_util.h"

int main(void)
{
    char a[] = "UD";
    CHECK(judgeCircle(a));

    char b[] = "LL";
    CHECK(!judgeCircle(b));

    char c[] = "URDL";
    CHECK(judgeCircle(c));

    char d[] = "";
    CHECK(judgeCircle(d));

    char e[] = "UUUDDDLR";
    CHECK(judgeCircle(e));

    char f[] = "R";
    CHECK(!judgeCircle(f));

    puts("657. Robot Return to Origin: OK");
    return 0;
}
