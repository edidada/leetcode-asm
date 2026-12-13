#include <stdio.h>
#include <string.h>
#include "test_util.h"

char *smallestGoodBase(char *n);

static void ck(const char *n, const char *want)
{
    char buf[32];
    strcpy(buf, n);
    char *got = smallestGoodBase(buf);
    CHECK_STR_EQ(got, want);
}

int main(void)
{
    ck("13", "3");
    ck("4681", "8");
    ck("1000000000000000000", "999999999999999999");
    ck("3", "2");
    ck("15", "2");
    puts("483. Smallest Good Base: OK");
    return 0;
}