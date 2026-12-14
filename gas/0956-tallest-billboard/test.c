#include <stdio.h>
#include "leetcode.h"
#include "test_util.h"

int main(void)
{
    int a[] = {1, 2, 3, 6};
    CHECK_EQ_INT(tallestBillboard(a, 4), 6);
    int b[] = {1, 2, 3, 4, 5, 6};
    CHECK_EQ_INT(tallestBillboard(b, 6), 10);
    int c[] = {1, 1};
    CHECK_EQ_INT(tallestBillboard(c, 2), 1);
    int d[] = {1, 2};
    CHECK_EQ_INT(tallestBillboard(d, 2), 0);
    puts("956. Tallest Billboard: OK");
    return 0;
}