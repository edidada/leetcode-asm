#include "test_util.h"

int *threeEqualParts(int *arr, int arrSize, int *returnSize);

int main(void)
{
    int a[] = {1, 0, 1, 0, 1};
    int n = 0;
    int *r = threeEqualParts(a, 5, &n);
    CHECK_EQ_INT(n, 2);
    CHECK_EQ_INT(r[0], 0);
    CHECK_EQ_INT(r[1], 3);

    int b[] = {1, 1, 0, 1, 1};
    int *r2 = threeEqualParts(b, 5, &n);
    CHECK_EQ_INT(r2[0], -1);
    CHECK_EQ_INT(r2[1], -1);

    int c[] = {1, 0, 1, 0, 1, 0};
    int *r3 = threeEqualParts(c, 6, &n);
    CHECK_EQ_INT(r3[0], 1);
    CHECK_EQ_INT(r3[1], 4);

    int e[] = {0, 0, 0};
    int *r4 = threeEqualParts(e, 3, &n);
    CHECK_EQ_INT(r4[0], 0);
    CHECK_EQ_INT(r4[1], 2);
    puts("927. Three Equal Parts: OK");
    return 0;
}