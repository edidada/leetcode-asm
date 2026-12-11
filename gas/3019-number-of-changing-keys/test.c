#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int countKeyChanges(char *s);

int main(void)
{
    char s1[] = "aAbBcC";
    CHECK_EQ_INT(countKeyChanges(s1), 2);

    char s2[] = "AaAaAaaA";
    CHECK_EQ_INT(countKeyChanges(s2), 0);

    char s3[] = "abc";
    CHECK_EQ_INT(countKeyChanges(s3), 2);

    char s4[] = "a";
    CHECK_EQ_INT(countKeyChanges(s4), 0);

    char s5[] = "aA";
    CHECK_EQ_INT(countKeyChanges(s5), 0);

    char s6[] = "aAbBcCdDeEfF";
    CHECK_EQ_INT(countKeyChanges(s6), 5);

    puts("3019. Number of Changing Keys: OK");
    return 0;
}
