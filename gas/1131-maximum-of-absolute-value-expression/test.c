#include "test_util.h"

int maxAbsValExpr(int *a, int na, int *b, int nb);

int main(void)
{
    int a1[3] = {1, 2, 3};
    int b1[3] = {4, 5, 6};
    CHECK_EQ_INT(maxAbsValExpr(a1, 3, b1, 3), 6);

    int a2[5] = {1, -2, -5, 0, 10};
    int b2[5] = {0, -2, -1, -7, -4};
    CHECK_EQ_INT(maxAbsValExpr(a2, 5, b2, 5), 20);

    int a3[2] = {0, 0};
    int b3[2] = {0, 0};
    CHECK_EQ_INT(maxAbsValExpr(a3, 2, b3, 2), 1);

    int a4[4] = {5, 5, 5, 5};
    int b4[4] = {5, 5, 5, 5};
    CHECK_EQ_INT(maxAbsValExpr(a4, 4, b4, 4), 3);

    int a5[4] = {1, 2, 3, 4};
    int b5[4] = {-1, 4, 5, 6};
    CHECK_EQ_INT(maxAbsValExpr(a5, 4, b5, 4), 13);
    puts("1131. Maximum of Absolute Value Expression: OK");
    return 0;
}