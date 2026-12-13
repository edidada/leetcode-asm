#include <stdio.h>
#include <string.h>
#include <stdbool.h>
#include "test_util.h"

bool isAdditiveNumber(char *num);

static void ck(const char *s, bool want)
{
    char buf[64];
    strcpy(buf, s);
    CHECK_EQ_INT(isAdditiveNumber(buf) ? 1 : 0, want ? 1 : 0);
}

int main(void)
{
    ck("112358", true);
    ck("199100199", true);
    ck("000", true);
    ck("101", false);
    ck("1023", false);
    ck("12", false);
    ck("1203", false);
    ck("198019823962", true);
    puts("306. Additive Number: OK");
    return 0;
}