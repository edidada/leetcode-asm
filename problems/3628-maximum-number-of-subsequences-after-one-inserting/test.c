#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

long long numOfSubsequences(char *s);

int main(void)
{
    CHECK_EQ_INT(numOfSubsequences("LMCT"), 2);
    CHECK_EQ_INT(numOfSubsequences("LCCT"), 4);
    CHECK_EQ_INT(numOfSubsequences("L"), 0);
    CHECK_EQ_INT(numOfSubsequences("LLCTT"), 8);
    CHECK_EQ_INT(numOfSubsequences("LCT"), 2);
    CHECK_EQ_INT(numOfSubsequences("TCL"), 0);
    CHECK_EQ_INT(numOfSubsequences("LLLTTT"), 9);
    CHECK_EQ_INT(numOfSubsequences("CCC"), 0);

    puts("3628. Maximum Number of Subsequences After One Inserting: OK");
    return 0;
}
