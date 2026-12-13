#include <stdio.h>
#include "leetcode.h"
#include "test_util.h"

static void ck(const char *in, const char *exp) {
    char buf[64];
    snprintf(buf, sizeof buf, "%s", in);
    char *got = nearestPalindromic(buf);
    printf("n=%s -> %s (expect %s)\n", in, got, exp);
    CHECK_STR_EQ(got, exp);
}

int main(void) {
    ck("123", "121");
    ck("1", "0");
    ck("8", "7");
    ck("9", "8");
    ck("10", "9");
    ck("11", "9");
    ck("99", "101");
    ck("100", "99");
    ck("1234", "1221");
    ck("999", "1001");
    ck("1000", "999");
    ck("1000000000000000000", "999999999999999999");
    puts("564. Find the Closest Palindrome: OK");
    return 0;
}