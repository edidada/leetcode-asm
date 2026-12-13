#include <stdio.h>
#include "leetcode.h"
#include "test_util.h"

int main(void) {
    static int a[] = {-2, 5, -1};
    CHECK_EQ_INT(countRangeSum(a, 3, -2, 2), 3);
    static int b[] = {0};
    CHECK_EQ_INT(countRangeSum(b, 1, 0, 0), 1);
    static int c[] = {0, -3, -3, 1, 1, 2};
    CHECK_EQ_INT(countRangeSum(c, 6, 3, 5), 2);
    static int d[] = {1, 2, 3};
    CHECK_EQ_INT(countRangeSum(d, 3, 0, 3), 4);
    static int e[] = {-1, -1};
    CHECK_EQ_INT(countRangeSum(e, 2, 0, 0), 0);
    puts("327. Count of Range Sum: OK");
    return 0;
}