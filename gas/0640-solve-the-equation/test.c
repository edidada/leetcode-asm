#include "leetcode.h"
#include "test_util.h"

int main(void)
{
    CHECK_STR_EQ(solveEquation("x+5-3+x=6+x-2"), "x=2");
    CHECK_STR_EQ(solveEquation("x=x"), "Infinite solutions");
    CHECK_STR_EQ(solveEquation("2x=x"), "x=0");
    CHECK_STR_EQ(solveEquation("x=x+2"), "No solution");
    CHECK_STR_EQ(solveEquation("2x+3x-6x=x+2"), "x=-1");
    puts("640. Solve the Equation: OK");
    return 0;
}