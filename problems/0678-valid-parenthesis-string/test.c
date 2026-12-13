#include <stdio.h>
#include <stdbool.h>
#include "leetcode.h"
#include "test_util.h"

int main(void) {
    CHECK(checkValidString("()"));
    CHECK(checkValidString("(*)"));
    CHECK(checkValidString("(*))"));
    CHECK(checkValidString("*"));
    CHECK(checkValidString("(*"));
    CHECK(!checkValidString("(*)))"));
    CHECK(!checkValidString("(((*)"));
    CHECK(!checkValidString(")"));
    puts("678. Valid Parenthesis String: OK");
    return 0;
}