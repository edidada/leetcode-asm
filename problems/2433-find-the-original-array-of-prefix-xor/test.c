#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int *findArray(int *pref, int prefSize, int *returnSize);

int main(void)
{
    int a1[] = {5, 2, 0, 3, 1};
    int e1[] = {5, 7, 2, 3, 2};
    int n1 = 0;
    int *r1 = findArray(a1, 5, &n1);
    CHECK_EQ_INT(n1, 5);
    CHECK_INT_ARRAY(r1, e1, 5);

    int a2[] = {13};
    int e2[] = {13};
    int n2 = 0;
    int *r2 = findArray(a2, 1, &n2);
    CHECK_EQ_INT(n2, 1);
    CHECK_INT_ARRAY(r2, e2, 1);

    int a3[] = {0, 0, 0};
    int e3[] = {0, 0, 0};
    int n3 = 0;
    int *r3 = findArray(a3, 3, &n3);
    CHECK_EQ_INT(n3, 3);
    CHECK_INT_ARRAY(r3, e3, 3);

    int a4[] = {1, 0};
    int e4[] = {1, 1};
    int n4 = 0;
    int *r4 = findArray(a4, 2, &n4);
    CHECK_EQ_INT(n4, 2);
    CHECK_INT_ARRAY(r4, e4, 2);

    puts("2433. Find The Original Array of Prefix Xor: OK");
    return 0;
}
