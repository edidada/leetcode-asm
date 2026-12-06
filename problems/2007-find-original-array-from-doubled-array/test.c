#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int *findOriginalArray(int *changed, int changedSize, int *returnSize);

int main(void)
{
    int sz = 0;
    int a1[] = {1, 3, 4, 2, 6, 8};
    int *r1 = findOriginalArray(a1, 6, &sz);
    int e1[] = {1, 3, 4};
    CHECK_EQ_INT(sz, 3);
    CHECK_INT_ARRAY(r1, e1, 3);

    int a2[] = {6, 3, 0, 1};
    int *r2 = findOriginalArray(a2, 4, &sz);
    CHECK_EQ_INT(sz, 0);
    (void)r2;

    int a3[] = {1};
    int *r3 = findOriginalArray(a3, 1, &sz);
    CHECK_EQ_INT(sz, 0);
    (void)r3;

    int a4[] = {0, 0, 0, 0};
    int *r4 = findOriginalArray(a4, 4, &sz);
    int e4[] = {0, 0};
    CHECK_EQ_INT(sz, 2);
    CHECK_INT_ARRAY(r4, e4, 2);

    int a5[] = {4, 1, 2, 2, 8, 4};
    int *r5 = findOriginalArray(a5, 6, &sz);
    int e5[] = {1, 2, 4};
    CHECK_EQ_INT(sz, 3);
    CHECK_INT_ARRAY(r5, e5, 3);

    int a6[] = {2, 1};
    int *r6 = findOriginalArray(a6, 2, &sz);
    int e6[] = {1};
    CHECK_EQ_INT(sz, 1);
    CHECK_INT_ARRAY(r6, e6, 1);

    puts("2007. Find Original Array From Doubled Array: OK");
    return 0;
}
