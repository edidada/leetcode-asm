#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int countKConstraintSubstrings(char *s, int k);

int main(void)
{
    CHECK_EQ_INT(countKConstraintSubstrings("10101", 1), 12);
    CHECK_EQ_INT(countKConstraintSubstrings("1010101", 2), 25);
    CHECK_EQ_INT(countKConstraintSubstrings("11111", 1), 15);
    CHECK_EQ_INT(countKConstraintSubstrings("010", 0), 3);

    puts("3258. Count Substrings That Satisfy K-Constraint I: OK");
    return 0;
}
