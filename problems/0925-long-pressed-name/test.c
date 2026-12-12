#include <stdbool.h>
#include "test_util.h"

bool isLongPressedName(char *name, char *typed);

int main(void)
{
    char a1[] = "alex", a2[] = "aaleex";
    CHECK_EQ_INT(isLongPressedName(a1, a2), 1);
    char b1[] = "saeed", b2[] = "ssaaedd";
    CHECK_EQ_INT(isLongPressedName(b1, b2), 0);
    char c1[] = "a", c2[] = "a";
    CHECK_EQ_INT(isLongPressedName(c1, c2), 1);
    char d1[] = "alex", d2[] = "alexx";
    CHECK_EQ_INT(isLongPressedName(d1, d2), 1);
    char e1[] = "rick", e2[] = "kric";
    CHECK_EQ_INT(isLongPressedName(e1, e2), 0);

    puts("925. Long Pressed Name: OK");
    return 0;
}