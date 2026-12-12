#include <stdbool.h>
#include "test_util.h"

char *rearrangeString(char *s, char x, char y);

int main(void)
{
    CHECK_STR_EQ(rearrangeString("abc", 'a', 'c'), "cba");
    CHECK_STR_EQ(rearrangeString("xyxy", 'x', 'y'), "yyxx");
    CHECK_STR_EQ(rearrangeString("aaa", 'a', 'b'), "aaa");
    CHECK_STR_EQ(rearrangeString("", 'a', 'b'), "");
    CHECK_STR_EQ(rearrangeString("bac", 'a', 'c'), "cba");

    puts("3992. Rearrange String to Avoid Character Pair: OK");
    return 0;
}