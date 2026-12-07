#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int minimumKeypresses(char *s);

int main(void)
{
    char s1[] = "abcdefghijkl";
    CHECK_EQ_INT(minimumKeypresses(s1), 15);

    char s2[] = "a";
    CHECK_EQ_INT(minimumKeypresses(s2), 1);

    char s3[] = "aa";
    CHECK_EQ_INT(minimumKeypresses(s3), 2);

    char s4[] = "abcdefghij";
    CHECK_EQ_INT(minimumKeypresses(s4), 11);

    char s5[] = "aaaaaaaaaabbbbbbbbbb";
    CHECK_EQ_INT(minimumKeypresses(s5), 20);

    puts("2268. Minimum Number of Keypresses: OK");
    return 0;
}
