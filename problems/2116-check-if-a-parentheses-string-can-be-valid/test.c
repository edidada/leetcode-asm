#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

bool canBeValid(char *s, char *locked);

int main(void)
{
    char s1[] = "))()))";
    char l1[] = "010100";
    CHECK(canBeValid(s1, l1));

    char s2[] = "()()";
    char l2[] = "0000";
    CHECK(canBeValid(s2, l2));

    char s3[] = ")";
    char l3[] = "0";
    CHECK(!canBeValid(s3, l3));

    char s4[] = ")(";
    char l4[] = "11";
    CHECK(!canBeValid(s4, l4));

    char s5[] = "(())";
    char l5[] = "1111";
    CHECK(canBeValid(s5, l5));

    char s6[] = ")(";
    char l6[] = "00";
    CHECK(canBeValid(s6, l6));

    char s7[] = "())(()";
    char l7[] = "000000";
    CHECK(canBeValid(s7, l7));

    puts("2116. Check if a Parentheses String Can Be Valid: OK");
    return 0;
}
