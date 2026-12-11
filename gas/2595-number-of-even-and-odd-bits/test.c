#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int *evenOddBit(int n, int *returnSize);

int main(void)
{
    int n1 = 0;
    int *r1 = evenOddBit(17, &n1);
    int e1[] = {2, 0};
    CHECK_EQ_INT(n1, 2);
    CHECK_INT_ARRAY(r1, e1, 2);

    int n2 = 0;
    int *r2 = evenOddBit(2, &n2);
    int e2[] = {0, 1};
    CHECK_EQ_INT(n2, 2);
    CHECK_INT_ARRAY(r2, e2, 2);

    int n3 = 0;
    int *r3 = evenOddBit(1, &n3);
    int e3[] = {1, 0};
    CHECK_EQ_INT(n3, 2);
    CHECK_INT_ARRAY(r3, e3, 2);

    int n4 = 0;
    int *r4 = evenOddBit(10, &n4);
    int e4[] = {0, 2};
    CHECK_EQ_INT(n4, 2);
    CHECK_INT_ARRAY(r4, e4, 2);

    int n5 = 0;
    int *r5 = evenOddBit(0, &n5);
    int e5[] = {0, 0};
    CHECK_EQ_INT(n5, 2);
    CHECK_INT_ARRAY(r5, e5, 2);

    puts("2595. Number of Even and Odd Bits: OK");
    return 0;
}
