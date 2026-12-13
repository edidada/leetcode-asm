#include <stdio.h>
#include <string.h>
#include "leetcode.h"
#include "test_util.h"

int main(void) {
    CHECK_EQ_INT(strongPasswordChecker("a"), 5);
    CHECK_EQ_INT(strongPasswordChecker("aA1"), 3);
    CHECK_EQ_INT(strongPasswordChecker("1337C0d3"), 0);
    CHECK_EQ_INT(strongPasswordChecker("aaa111"), 2);
    CHECK_EQ_INT(strongPasswordChecker("ABABABABABABABABABAB1"), 2);
    CHECK_EQ_INT(strongPasswordChecker("aaaaaaaaaaaaaaaaaaaaa"), 7);
    CHECK_EQ_INT(strongPasswordChecker("aaaaaaa"), 2);
    puts("420. Strong Password Checker: OK");
    return 0;
}