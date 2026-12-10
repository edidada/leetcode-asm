#include "test_util.h"

int *addNegabinary(int *a1, int n1, int *a2, int n2, int *returnSize);

static void chk(int *a1, int n1, int *a2, int n2, const int *exp, int en)
{
    int sz = 0;
    int *r = addNegabinary(a1, n1, a2, n2, &sz);
    CHECK_EQ_INT(sz, en);
    CHECK_INT_ARRAY(r, exp, en);
    free(r);
}

int main(void)
{
    int a1[5] = {1, 1, 1, 1, 1};
    int a2[3] = {1, 0, 1};
    int e1[5] = {1, 0, 0, 0, 0};
    chk(a1, 5, a2, 3, e1, 5);

    int b1[1] = {0};
    int b2[1] = {0};
    int e2[1] = {0};
    chk(b1, 1, b2, 1, e2, 1);

    int d1[1] = {1};
    int d2[1] = {1};
    int e3[3] = {1, 1, 0};
    chk(d1, 1, d2, 1, e3, 3);

    int f1[3] = {1, 1, 1};
    int f2[1] = {1};
    int e4[3] = {1, 0, 0};
    chk(f1, 3, f2, 1, e4, 3);
    puts("1073. Adding Two Negabinary Numbers: OK");
    return 0;
}