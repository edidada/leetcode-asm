#include <stdbool.h>
#include "test_util.h"

int *countOppositeParity(int *nums, int numsSize, int *returnSize);

int main(void)
{
    int a[] = {1, 2, 3, 4};
    int n1 = 0;
    int *r1 = countOppositeParity(a, 4, &n1);
    int e1[] = {2, 1, 1, 0};
    CHECK_EQ_INT(n1, 4);
    CHECK_INT_ARRAY(r1, e1, 4);

    int b[] = {2, 2};
    int n2 = 0;
    int *r2 = countOppositeParity(b, 2, &n2);
    int e2[] = {0, 0};
    CHECK_EQ_INT(n2, 2);
    CHECK_INT_ARRAY(r2, e2, 2);

    int c[] = {1, 2};
    int n3 = 0;
    int *r3 = countOppositeParity(c, 2, &n3);
    int e3[] = {1, 0};
    CHECK_EQ_INT(n3, 2);
    CHECK_INT_ARRAY(r3, e3, 2);

    puts("3917. Count Indices With Opposite Parity: OK");
    return 0;
}