#include "test_util.h"

int scoreOfParentheses(char *s);

int main(void)
{
    CHECK_EQ_INT(scoreOfParentheses("()"), 1);
    CHECK_EQ_INT(scoreOfParentheses("(())"), 2);
    CHECK_EQ_INT(scoreOfParentheses("()()"), 2);
    CHECK_EQ_INT(scoreOfParentheses("(()(()))"), 6);
    CHECK_EQ_INT(scoreOfParentheses("((((()))))"), 16);
    puts("856. Score of Parentheses: OK");
    return 0;
}