#include <stdbool.h>
#include <stdint.h>
#include <string.h>

#include "test_util.h"

int minLength(char *s, int numOps);

int main(void)
{
    char a1[] = "000001";
    CHECK_EQ_INT(minLength(a1, 1), 2);

    char a2[] = "0000";
    CHECK_EQ_INT(minLength(a2, 2), 1);

    char a3[] = "0101";
    CHECK_EQ_INT(minLength(a3, 0), 1);

    char a4[] = "111";
    CHECK_EQ_INT(minLength(a4, 1), 1);

    char a5[] = "00000";
    CHECK_EQ_INT(minLength(a5, 1), 2);

    char a6[] = "1";
    CHECK_EQ_INT(minLength(a6, 0), 1);

    char big[501];
    memset(big, '0', 500);
    big[500] = '\0';
    CHECK_EQ_INT(minLength(big, 10), 45);
    CHECK_EQ_INT(minLength(big, 250), 1);

    char alt[2001];
    for (int i = 0; i < 2000; ++i)
        alt[i] = (i & 1) ? '1' : '0';
    alt[2000] = '\0';
    CHECK_EQ_INT(minLength(alt, 0), 1);

    puts("3399. Smallest Substring With Identical Characters II: OK");
    return 0;
}
