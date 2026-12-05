#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int minLength(char *s);

int main(void)
{
    char a1[] = "ABFCACDB";
    CHECK_EQ_INT(minLength(a1), 2);

    char a2[] = "ACBBD";
    CHECK_EQ_INT(minLength(a2), 5);

    char a3[] = "ABBA";
    CHECK_EQ_INT(minLength(a3), 2);

    char a4[] = "";
    CHECK_EQ_INT(minLength(a4), 0);

    char a5[] = "CD";
    CHECK_EQ_INT(minLength(a5), 0);

    char a6[] = "ABCD";
    CHECK_EQ_INT(minLength(a6), 0);

    char a7[] = "AABB";
    CHECK_EQ_INT(minLength(a7), 0);

    puts("2696. Minimum String Length After Removing Substrings: OK");
    return 0;
}
