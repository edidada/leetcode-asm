#include "test_util.h"

int minInsertions(char *s);

int main(void)
{
    char a[] = "(()))";
    CHECK_EQ_INT(minInsertions(a), 1);
    char b[] = "())";
    CHECK_EQ_INT(minInsertions(b), 0);
    char c[] = "))())(";
    CHECK_EQ_INT(minInsertions(c), 3);
    char d[] = "(";
    CHECK_EQ_INT(minInsertions(d), 2);
    char e[] = ")";
    CHECK_EQ_INT(minInsertions(e), 2);
    char f[] = "()()()";
    CHECK_EQ_INT(minInsertions(f), 3);
    puts("1541. Minimum Insertions to Balance a Parentheses String: OK");
    return 0;
}
