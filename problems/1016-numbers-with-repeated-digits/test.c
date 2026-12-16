#include <stdio.h>
#include "leetcode.h"
#include "test_util.h"

int main(void)
{
    CHECK_EQ_INT(numDupDigitsAtMostN(1), 0);
    CHECK_EQ_INT(numDupDigitsAtMostN(9), 0);
    CHECK_EQ_INT(numDupDigitsAtMostN(10), 0);
    CHECK_EQ_INT(numDupDigitsAtMostN(11), 1);
    CHECK_EQ_INT(numDupDigitsAtMostN(20), 1);
    CHECK_EQ_INT(numDupDigitsAtMostN(100), 10);
    CHECK_EQ_INT(numDupDigitsAtMostN(101), 11);
    CHECK_EQ_INT(numDupDigitsAtMostN(1000), 262);
    CHECK_EQ_INT(numDupDigitsAtMostN(1000000000), 994388230);

    /* 暴力对照小范围 */
    int expect = 0;
    for (int n = 1; n <= 5000; n++) {
        int x = n, mask = 0, dup = 0;
        while (x > 0) {
            int d = x % 10;
            if (mask & (1 << d)) { dup = 1; break; }
            mask |= 1 << d;
            x /= 10;
        }
        expect += dup;
        if (numDupDigitsAtMostN(n) != expect) {
            fprintf(stderr, "FAIL n=%d expected %d got %d\n", n, expect, numDupDigitsAtMostN(n));
            return 1;
        }
    }

    puts("1016. Numbers With Repeated Digits: OK");
    return 0;
}