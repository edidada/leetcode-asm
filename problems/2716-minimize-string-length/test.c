#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int minimizedStringLength(char *s);

int main(void)
{
    char a1[] = "aaabc";
    CHECK_EQ_INT(minimizedStringLength(a1), 3);

    char a2[] = "cbbd";
    CHECK_EQ_INT(minimizedStringLength(a2), 3);

    char a3[] = "dddaaa";
    CHECK_EQ_INT(minimizedStringLength(a3), 2);

    char a4[] = "abc";
    CHECK_EQ_INT(minimizedStringLength(a4), 3);

    char a5[] = "";
    CHECK_EQ_INT(minimizedStringLength(a5), 0);

    char a6[] = "zzzzzzzzzz";
    CHECK_EQ_INT(minimizedStringLength(a6), 1);

    puts("2716. Minimize String Length: OK");
    return 0;
}
