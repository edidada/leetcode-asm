#include "test_util.h"

int *lastVisitedIntegers(int *nums, int numsSize, int *returnSize);

int main(void)
{
    int a1[] = {1, 2, -1, -1, -1};
    int want1[] = {2, 1, -1};
    int n1 = -1;
    int *r1 = lastVisitedIntegers(a1, 5, &n1);
    CHECK_EQ_INT(n1, 3);
    CHECK_INT_ARRAY(r1, want1, 3);

    int a2[] = {1, -1, 2, -1, -1};
    int want2[] = {1, 2, 1};
    int n2 = -1;
    int *r2 = lastVisitedIntegers(a2, 5, &n2);
    CHECK_EQ_INT(n2, 3);
    CHECK_INT_ARRAY(r2, want2, 3);

    int a3[] = {-1, -1};
    int want3[] = {-1, -1};
    int n3 = -1;
    int *r3 = lastVisitedIntegers(a3, 2, &n3);
    CHECK_EQ_INT(n3, 2);
    CHECK_INT_ARRAY(r3, want3, 2);

    int a4[] = {3, 4, 5};
    int n4 = -1;
    int *r4 = lastVisitedIntegers(a4, 3, &n4);
    CHECK_EQ_INT(n4, 0);
    CHECK(r4 != NULL);

    puts("2899. Last Visited Integers: OK");
    return 0;
}
