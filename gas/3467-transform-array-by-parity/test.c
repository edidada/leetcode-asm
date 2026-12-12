#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int *transformArray(int *nums, int numsSize, int *returnSize);

int main(void)
{
    int a1[] = {4, 3, 2, 1};
    int size1 = 0;
    int *r1 = transformArray(a1, 4, &size1);
    int e1[] = {4, 2, 3, 1};
    CHECK_EQ_INT(size1, 4);
    CHECK_INT_ARRAY(r1, e1, 4);

    int a2[] = {1, 2, 3, 4, 5, 6};
    int size2 = 0;
    int *r2 = transformArray(a2, 6, &size2);
    int e2[] = {2, 4, 6, 1, 3, 5};
    CHECK_EQ_INT(size2, 6);
    CHECK_INT_ARRAY(r2, e2, 6);

    int a3[] = {0};
    int size3 = 0;
    int *r3 = transformArray(a3, 1, &size3);
    int e3[] = {0};
    CHECK_EQ_INT(size3, 1);
    CHECK_INT_ARRAY(r3, e3, 1);

    int a4[] = {-2, -1, 3};
    int size4 = 0;
    int *r4 = transformArray(a4, 3, &size4);
    int e4[] = {-2, -1, 3};
    CHECK_EQ_INT(size4, 3);
    CHECK_INT_ARRAY(r4, e4, 3);

    puts("3467. Transform Array by Parity: OK");
    return 0;
}
