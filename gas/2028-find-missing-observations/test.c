#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int *missingRolls(int *rolls, int rollsSize, int mean, int n, int *returnSize);

int main(void)
{
    int sz = 0;

    int a1[] = {3, 2, 4, 3};
    int *r1 = missingRolls(a1, 4, 4, 2, &sz);
    int e1[] = {6, 6};
    CHECK_EQ_INT(sz, 2);
    CHECK_INT_ARRAY(r1, e1, 2);

    int a2[] = {1, 5, 6};
    int *r2 = missingRolls(a2, 3, 3, 4, &sz);
    int e2[] = {3, 2, 2, 2};
    CHECK_EQ_INT(sz, 4);
    CHECK_INT_ARRAY(r2, e2, 4);

    int a3[] = {1, 2, 3, 4};
    int *r3 = missingRolls(a3, 4, 6, 4, &sz);
    CHECK_EQ_INT(sz, 0);
    (void)r3;

    int a4[] = {1};
    int *r4 = missingRolls(a4, 1, 3, 1, &sz);
    int e4[] = {5};
    CHECK_EQ_INT(sz, 1);
    CHECK_INT_ARRAY(r4, e4, 1);

    int a5[] = {6, 6, 6};
    int *r5 = missingRolls(a5, 3, 4, 1, &sz);
    CHECK_EQ_INT(sz, 0);
    (void)r5;

    puts("2028. Find Missing Observations: OK");
    return 0;
}
