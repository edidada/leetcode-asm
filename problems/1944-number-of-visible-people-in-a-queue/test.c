#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int *canSeePersonsCount(int *heights, int heightsSize, int *returnSize);

int main(void)
{
    int a1[] = {10, 6, 8, 5, 11, 9};
    int e1[] = {3, 1, 2, 1, 1, 0};
    int n1 = -1;
    int *r1 = canSeePersonsCount(a1, 6, &n1);
    CHECK_EQ_INT(n1, 6);
    CHECK_INT_ARRAY(r1, e1, 6);

    int a2[] = {5, 1};
    int e2[] = {1, 0};
    int n2 = -1;
    int *r2 = canSeePersonsCount(a2, 2, &n2);
    CHECK_EQ_INT(n2, 2);
    CHECK_INT_ARRAY(r2, e2, 2);

    int a3[] = {1, 2, 3};
    int e3[] = {1, 1, 0};
    int n3 = -1;
    int *r3 = canSeePersonsCount(a3, 3, &n3);
    CHECK_EQ_INT(n3, 3);
    CHECK_INT_ARRAY(r3, e3, 3);

    int a4[] = {3, 1, 2};
    int e4[] = {2, 1, 0};
    int n4 = -1;
    int *r4 = canSeePersonsCount(a4, 3, &n4);
    CHECK_EQ_INT(n4, 3);
    CHECK_INT_ARRAY(r4, e4, 3);

    int a5[] = {7};
    int e5[] = {0};
    int n5 = -1;
    int *r5 = canSeePersonsCount(a5, 1, &n5);
    CHECK_EQ_INT(n5, 1);
    CHECK_INT_ARRAY(r5, e5, 1);

    puts("1944. Number of Visible People in a Queue: OK");
    return 0;
}
