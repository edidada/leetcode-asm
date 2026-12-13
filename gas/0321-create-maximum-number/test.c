#include <stdio.h>
#include "leetcode.h"
#include "test_util.h"

int main(void) {
    int n;
    static int a[] = {3, 4, 6, 5};
    static int b[] = {9, 1, 2, 5, 8, 3};
    int *r = maxNumber(a, 4, b, 6, 5, &n);
    CHECK_EQ_INT(n, 10);
    {
        int e[] = {9, 8, 6, 5, 3, 4, 6, 5, 2, 1};
        CHECK_INT_ARRAY(r, e, 10);
    }
    static int c[] = {6, 7};
    static int d[] = {6, 0, 4};
    r = maxNumber(c, 2, d, 3, 5, &n);
    CHECK_EQ_INT(n, 5);
    {
        int e[] = {6, 7, 6, 0, 4};
        CHECK_INT_ARRAY(r, e, 5);
    }
    static int e1[] = {3, 9};
    static int e2[] = {8, 9};
    r = maxNumber(e1, 2, e2, 2, 4, &n);
    {
        int e[] = {9, 8, 9, 3};
        CHECK_INT_ARRAY(r, e, 4);
    }
    static int f[] = {1, 2};
    static int g[] = {9, 8, 7};
    r = maxNumber(f, 2, g, 3, 5, &n);
    {
        int e[] = {9, 8, 7, 1, 2};
        CHECK_INT_ARRAY(r, e, 5);
    }
    static int h[] = {8, 1};
    static int i2[] = {9};
    r = maxNumber(h, 2, i2, 1, 3, &n);
    {
        int e[] = {9, 8, 1};
        CHECK_INT_ARRAY(r, e, 3);
    }
    puts("321. Create Maximum Number: OK");
    return 0;
}