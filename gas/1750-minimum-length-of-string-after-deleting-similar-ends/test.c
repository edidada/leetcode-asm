#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int minimumLength(char *s);

int main(void)
{
    char s1[] = "ca";
    CHECK_EQ_INT(minimumLength(s1), 2);

    char s2[] = "caba";
    CHECK_EQ_INT(minimumLength(s2), 4);

    char s3[] = "abba";
    CHECK_EQ_INT(minimumLength(s3), 0);

    char s4[] = "a";
    CHECK_EQ_INT(minimumLength(s4), 1);

    char s5[] = "aaaa";
    CHECK_EQ_INT(minimumLength(s5), 0);

    char s6[] = "aabaa";
    CHECK_EQ_INT(minimumLength(s6), 1);

    puts("1750. Minimum Length of String After Deleting Similar Ends: OK");
    return 0;
}
