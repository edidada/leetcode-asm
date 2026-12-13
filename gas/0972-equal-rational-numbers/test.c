#include <stdio.h>
#include "leetcode.h"
#include "test_util.h"

int main(void) {
    CHECK(isRationalEqual("0.(52)", "0.5(25)"));
    CHECK(isRationalEqual("0.1666(6)", "0.166(66)"));
    CHECK(isRationalEqual("0.9(9)", "1."));
    CHECK(!isRationalEqual("1.0", "1.1"));
    CHECK(isRationalEqual("0.1(6)", "0.16(6)"));
    CHECK(isRationalEqual("0.5", "0.5"));
    CHECK(!isRationalEqual("0.5", "0.50(0)"));
    puts("972. Equal Rational Numbers: OK");
    return 0;
}