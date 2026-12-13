#include <stdio.h>
#include "leetcode.h"
#include "test_util.h"

int main(void) {
    int p1[] = {1, 2, 3};
    int c1[] = {0, 1, 1};
    int p2[] = {1, 2, 3};
    int c2[] = {0, 1, 2};
    int p3[] = {2};
    int c3[] = {1};
    int p4[] = {5, 3, 7};
    int c4[] = {0, 0, 2};
    CHECK_EQ_INT(findMaximizedCapital(2, 0, p1, 3, c1, 3), 4);
    CHECK_EQ_INT(findMaximizedCapital(3, 0, p2, 3, c2, 3), 6);
    CHECK_EQ_INT(findMaximizedCapital(1, 0, p2, 3, c2, 3), 1);
    CHECK_EQ_INT(findMaximizedCapital(1, 1, p3, 1, c3, 1), 3);
    CHECK_EQ_INT(findMaximizedCapital(1, 0, p4, 3, c4, 3), 5);
    CHECK_EQ_INT(findMaximizedCapital(2, 0, p4, 3, c4, 3), 12);
    puts("502. IPO: OK");
    return 0;
}