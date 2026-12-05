#include "leetcode.h"
#include "test_util.h"

int main(void)
{
    char *op1[] = {"5", "2", "C", "D", "+"};
    CHECK_EQ_INT(calPoints(op1, 5), 30);

    char *op2[] = {"5", "-2", "4", "C", "D", "9", "+", "+"};
    CHECK_EQ_INT(calPoints(op2, 8), 27);

    char *op3[] = {"1"};
    CHECK_EQ_INT(calPoints(op3, 1), 1);

    char *op4[] = {"1", "C"};
    CHECK_EQ_INT(calPoints(op4, 2), 0);

    char *op5[] = {"10", "20", "+", "C", "-5"};
    CHECK_EQ_INT(calPoints(op5, 5), 25);

    puts("682. Baseball Game: OK");
    return 0;
}
