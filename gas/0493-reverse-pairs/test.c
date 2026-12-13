#include <stdio.h>
#include "leetcode.h"
#include "test_util.h"

int main(void) {
    int a[] = {1, 3, 2, 3, 1};
    int b[] = {2, 4, 3, 5, 1};
    int c[] = {2147483647, 2147483647, 2147483647, 2147483647};
    int d[] = {-5, -5};
    int e[] = {1};
    CHECK_EQ_INT(reversePairs(a, 5), 2);
    CHECK_EQ_INT(reversePairs(b, 5), 3);
    CHECK_EQ_INT(reversePairs(c, 4), 0);
    CHECK_EQ_INT(reversePairs(d, 2), 1);
    CHECK_EQ_INT(reversePairs(e, 1), 0);
    puts("493. Reverse Pairs: OK");
    return 0;
}