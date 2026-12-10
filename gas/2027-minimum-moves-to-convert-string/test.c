#include <stdbool.h>
#include <stdint.h>

#include "test_util.h"

int minimumMoves(char *s);

int main(void)
{
    char s1[] = "XXX";
    CHECK_EQ_INT(minimumMoves(s1), 1);

    char s2[] = "XXOX";
    CHECK_EQ_INT(minimumMoves(s2), 2);

    char s3[] = "OOOO";
    CHECK_EQ_INT(minimumMoves(s3), 0);

    char s4[] = "OXOX";
    CHECK_EQ_INT(minimumMoves(s4), 1);

    char s5[] = "XXOXOX";
    CHECK_EQ_INT(minimumMoves(s5), 2);

    char s6[] = "X";
    CHECK_EQ_INT(minimumMoves(s6), 1);

    puts("2027. Minimum Moves to Convert String: OK");
    return 0;
}
