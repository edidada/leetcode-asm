#include <stdbool.h>
#include <stdint.h>

#include "test_util.h"

int secondHighest(char *s);

int main(void)
{
    char a1[] = "dfa12321afd";
    CHECK_EQ_INT(secondHighest(a1), 2);

    char a2[] = "abc1111";
    CHECK_EQ_INT(secondHighest(a2), -1);

    char a3[] = "sjhtz8344";
    CHECK_EQ_INT(secondHighest(a3), 4);

    char a4[] = "abc";
    CHECK_EQ_INT(secondHighest(a4), -1);

    char a5[] = "ck077";
    CHECK_EQ_INT(secondHighest(a5), 0);

    char a6[] = "0";
    CHECK_EQ_INT(secondHighest(a6), -1);

    char a7[] = "9";
    CHECK_EQ_INT(secondHighest(a7), -1);

    char a8[] = "91";
    CHECK_EQ_INT(secondHighest(a8), 1);

    char a9[] = "1234567890";
    CHECK_EQ_INT(secondHighest(a9), 8);

    char a10[] = "aaaa999bbbb";
    CHECK_EQ_INT(secondHighest(a10), -1);

    puts("1796. Second Largest Digit in a String: OK");
    return 0;
}
