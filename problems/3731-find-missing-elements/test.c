#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int *findMissingElements(int *nums, int numsSize, int *returnSize);

int main(void)
{
    int size1 = 0;
    int a1[] = {1, 4, 2, 5};
    int *r1 = findMissingElements(a1, 4, &size1);
    int e1[] = {3};
    CHECK_EQ_INT(size1, 1);
    CHECK_INT_ARRAY(r1, e1, 1);

    int size2 = 0;
    int a2[] = {7, 8, 6, 9};
    int *r2 = findMissingElements(a2, 4, &size2);
    CHECK_EQ_INT(size2, 0);
    (void)r2;

    int size3 = 0;
    int a3[] = {5, 1};
    int *r3 = findMissingElements(a3, 2, &size3);
    int e3[] = {2, 3, 4};
    CHECK_EQ_INT(size3, 3);
    CHECK_INT_ARRAY(r3, e3, 3);

    int size4 = 0;
    int a4[] = {1, 2, 3};
    int *r4 = findMissingElements(a4, 3, &size4);
    CHECK_EQ_INT(size4, 0);
    (void)r4;

    int size5 = 0;
    int a5[] = {10, 7, 9};
    int *r5 = findMissingElements(a5, 3, &size5);
    int e5[] = {8};
    CHECK_EQ_INT(size5, 1);
    CHECK_INT_ARRAY(r5, e5, 1);

    puts("3731. Find Missing Elements: OK");
    return 0;
}
