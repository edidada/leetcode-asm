#include <stdio.h>
#include "leetcode.h"
#include "test_util.h"

int main(void) {
    CHECK_EQ_INT(repeatedStringMatch("abcd", "cdabcdab"), 3);
    CHECK_EQ_INT(repeatedStringMatch("a", "aa"), 2);
    CHECK_EQ_INT(repeatedStringMatch("a", "a"), 1);
    CHECK_EQ_INT(repeatedStringMatch("abc", "wxyz"), -1);
    CHECK_EQ_INT(repeatedStringMatch("abc", "cabcabca"), 4);
    puts("686. Repeated String Match: OK");
    return 0;
}