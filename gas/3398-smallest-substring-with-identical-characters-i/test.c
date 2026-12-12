#include <stdbool.h>
#include <stdint.h>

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

    char a6[] = "000";
    CHECK_EQ_INT(minLength(a6, 0), 3);

    puts("3398. Smallest Substring With Identical Characters I: OK");
    return 0;
}
