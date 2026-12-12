#include "test_util.h"

int *findMissingElements(int *nums, int numsSize, int *returnSize);

int main(void)
{
    int a1[] = {1, 4, 2, 5};
    int n1 = -1;
    int *r1 = findMissingElements(a1, 4, &n1);
    CHECK_EQ_INT(n1, 1);
    int e1[] = {3};
    CHECK_INT_ARRAY(r1, e1, 1);

    int a2[] = {7, 8, 6, 9};
    int n2 = -1;
    findMissingElements(a2, 4, &n2);
    CHECK_EQ_INT(n2, 0);

    int a3[] = {5, 1};
    int n3 = -1;
    int *r3 = findMissingElements(a3, 2, &n3);
    CHECK_EQ_INT(n3, 3);
    int e3[] = {2, 3, 4};
    CHECK_INT_ARRAY(r3, e3, 3);

    puts("3731. Find Missing Elements: OK");
    return 0;
}
