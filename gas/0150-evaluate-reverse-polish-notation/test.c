#include "test_util.h"

int evalRPN(char **tokens, int tokensSize);

int main(void)
{
    char *t1[] = {"2", "1", "+", "3", "*"};
    CHECK_EQ_INT(evalRPN(t1, 5), 9);

    char *t2[] = {"4", "13", "5", "/", "+"};
    CHECK_EQ_INT(evalRPN(t2, 5), 6);

    char *t3[] = {"10", "6", "9", "3", "+", "-11", "*", "/", "*", "17", "+", "5", "+"};
    CHECK_EQ_INT(evalRPN(t3, 13), 22);

    char *t4[] = {"7"};
    CHECK_EQ_INT(evalRPN(t4, 1), 7);

    char *t5[] = {"-3", "4", "*"};
    CHECK_EQ_INT(evalRPN(t5, 3), -12);

    puts("150. Evaluate Reverse Polish Notation: OK");
    return 0;
}
