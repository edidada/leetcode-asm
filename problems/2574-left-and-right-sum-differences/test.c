#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int *leftRightDifference(int *nums, int numsSize, int *returnSize);

int main(void)
{
    int a1[] = {10, 4, 8, 3};
    int n1 = 0;
    int *r1 = leftRightDifference(a1, 4, &n1);
    int e1[] = {15, 1, 11, 22};
    CHECK_EQ_INT(n1, 4);
    CHECK_INT_ARRAY(r1, e1, 4);

    int a2[] = {1};
    int n2 = 0;
    int *r2 = leftRightDifference(a2, 1, &n2);
    int e2[] = {0};
    CHECK_EQ_INT(n2, 1);
    CHECK_INT_ARRAY(r2, e2, 1);

    int a3[] = {1, 2, 3};
    int n3 = 0;
    int *r3 = leftRightDifference(a3, 3, &n3);
    int e3[] = {5, 2, 3};
    CHECK_EQ_INT(n3, 3);
    CHECK_INT_ARRAY(r3, e3, 3);

    int a4[] = {0, 0, 0};
    int n4 = 0;
    int *r4 = leftRightDifference(a4, 3, &n4);
    int e4[] = {0, 0, 0};
    CHECK_EQ_INT(n4, 3);
    CHECK_INT_ARRAY(r4, e4, 3);

    puts("2574. Left and Right Sum Differences: OK");
    return 0;
}
