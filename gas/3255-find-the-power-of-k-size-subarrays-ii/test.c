#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int *resultsArray(int *nums, int numsSize, int k, int *returnSize);

int main(void)
{
    int a1[] = {1, 2, 3, 4, 3, 2, 5};
    int n1 = 0;
    int *r1 = resultsArray(a1, 7, 3, &n1);
    CHECK_EQ_INT(n1, 5);
    int e1[] = {3, 4, -1, -1, -1};
    CHECK_INT_ARRAY(r1, e1, 5);

    int a2[] = {1, 2, 3, 4, 3, 2};
    int n2 = 0;
    int *r2 = resultsArray(a2, 6, 2, &n2);
    CHECK_EQ_INT(n2, 5);
    int e2[] = {2, 3, 4, -1, -1};
    CHECK_INT_ARRAY(r2, e2, 5);

    int a3[] = {2, 2, 2};
    int n3 = 0;
    int *r3 = resultsArray(a3, 3, 2, &n3);
    CHECK_EQ_INT(n3, 2);
    int e3[] = {-1, -1};
    CHECK_INT_ARRAY(r3, e3, 2);

    int a4[] = {1, 2, 3};
    int n4 = 0;
    int *r4 = resultsArray(a4, 3, 3, &n4);
    CHECK_EQ_INT(n4, 1);
    CHECK_EQ_INT(r4[0], 3);

    puts("3255. Find the Power of K-Size Subarrays II: OK");
    return 0;
}
