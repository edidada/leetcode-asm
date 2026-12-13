#include <stdio.h>
#include "leetcode.h"
#include "test_util.h"

int main(void) {
    int n;
    static int a[] = {5, 2, 6, 1};
    int *r = countSmaller(a, 4, &n);
    CHECK_EQ_INT(n, 4);
    {
        int e[] = {2, 1, 1, 0};
        CHECK_INT_ARRAY(r, e, 4);
    }
    static int b[] = {-1};
    r = countSmaller(b, 1, &n);
    CHECK_EQ_INT(n, 1);
    {
        int e[] = {0};
        CHECK_INT_ARRAY(r, e, 1);
    }
    static int c[] = {3, 4, 9, 6, 1};
    r = countSmaller(c, 5, &n);
    {
        int e[] = {1, 1, 2, 1, 0};
        CHECK_INT_ARRAY(r, e, 5);
    }
    static int d[] = {2, 0, 1};
    r = countSmaller(d, 3, &n);
    {
        int e[] = {2, 0, 0};
        CHECK_INT_ARRAY(r, e, 3);
    }
    puts("315. Count of Smaller Numbers After Self: OK");
    return 0;
}