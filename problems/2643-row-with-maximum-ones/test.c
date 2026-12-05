#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int *rowAndMaximumOnes(int **mat, int matSize, int *matColSize, int *returnSize);

int main(void)
{
    int a0[] = {0, 1};
    int a1[] = {1, 0};
    int *m1[] = {a0, a1};
    int cs1[] = {2, 2};
    int n1 = 0;
    int *r1 = rowAndMaximumOnes(m1, 2, cs1, &n1);
    int e1[] = {0, 1};
    CHECK_EQ_INT(n1, 2);
    CHECK_INT_ARRAY(r1, e1, 2);

    int b0[] = {0, 0};
    int b1[] = {0, 0};
    int *m2[] = {b0, b1};
    int cs2[] = {2, 2};
    int n2 = 0;
    int *r2 = rowAndMaximumOnes(m2, 2, cs2, &n2);
    int e2[] = {0, 0};
    CHECK_EQ_INT(n2, 2);
    CHECK_INT_ARRAY(r2, e2, 2);

    int c0[] = {0, 1};
    int c1[] = {1, 1};
    int *m3[] = {c0, c1};
    int cs3[] = {2, 2};
    int n3 = 0;
    int *r3 = rowAndMaximumOnes(m3, 2, cs3, &n3);
    int e3[] = {1, 2};
    CHECK_EQ_INT(n3, 2);
    CHECK_INT_ARRAY(r3, e3, 2);

    int d0[] = {1, 0, 0};
    int d1[] = {0, 1, 0};
    int *m4[] = {d0, d1};
    int cs4[] = {3, 3};
    int n4 = 0;
    int *r4 = rowAndMaximumOnes(m4, 2, cs4, &n4);
    int e4[] = {0, 1};
    CHECK_EQ_INT(n4, 2);
    CHECK_INT_ARRAY(r4, e4, 2);

    puts("2643. Row With Maximum Ones: OK");
    return 0;
}
