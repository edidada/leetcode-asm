#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int *decrypt(int *code, int codeSize, int k, int *returnSize);

int main(void)
{
    int size1 = 0;
    int a1[] = {5, 7, 1, 4};
    int *r1 = decrypt(a1, 4, 3, &size1);
    int e1[] = {12, 10, 16, 13};
    CHECK_EQ_INT(size1, 4);
    CHECK_INT_ARRAY(r1, e1, 4);

    int size2 = 0;
    int a2[] = {1, 2, 3, 4};
    int *r2 = decrypt(a2, 4, 0, &size2);
    int e2[] = {0, 0, 0, 0};
    CHECK_EQ_INT(size2, 4);
    CHECK_INT_ARRAY(r2, e2, 4);

    int size3 = 0;
    int a3[] = {2, 4, 9, 3};
    int *r3 = decrypt(a3, 4, -2, &size3);
    int e3[] = {12, 5, 6, 13};
    CHECK_EQ_INT(size3, 4);
    CHECK_INT_ARRAY(r3, e3, 4);

    int size4 = 0;
    int a4[] = {1, 2, 3, 4};
    int *r4 = decrypt(a4, 4, 1, &size4);
    int e4[] = {2, 3, 4, 1};
    CHECK_EQ_INT(size4, 4);
    CHECK_INT_ARRAY(r4, e4, 4);

    int size5 = 0;
    int a5[] = {2, 4, 9, 3};
    int *r5 = decrypt(a5, 4, 3, &size5);
    int e5[] = {16, 14, 9, 15};
    CHECK_EQ_INT(size5, 4);
    CHECK_INT_ARRAY(r5, e5, 4);

    int size6 = 0;
    int a6[] = {1};
    int *r6 = decrypt(a6, 1, 0, &size6);
    int e6[] = {0};
    CHECK_EQ_INT(size6, 1);
    CHECK_INT_ARRAY(r6, e6, 1);

    puts("1652. Defuse the Bomb: OK");
    return 0;
}
