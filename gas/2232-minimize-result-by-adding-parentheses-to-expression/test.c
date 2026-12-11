#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

char *minimizeResult(char *expression);

int main(void)
{
    CHECK_STR_EQ(minimizeResult("247+38"), "2(47+38)");
    CHECK_STR_EQ(minimizeResult("12+34"), "1(2+3)4");
    CHECK_STR_EQ(minimizeResult("999+999"), "(999+999)");
    CHECK_STR_EQ(minimizeResult("1+1"), "(1+1)");
    CHECK_STR_EQ(minimizeResult("56+7"), "(56+7)");

    puts("2232. Minimize Result by Adding Parentheses to Expression: OK");
    return 0;
}
