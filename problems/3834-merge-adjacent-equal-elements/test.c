#include <stdbool.h>
#include "test_util.h"

long long *mergeAdjacent(int *nums, int numsSize, int *returnSize);

int main(void)
{
    int a[] = {2, 2, 4};
    int n1 = 0;
    long long *r1 = mergeAdjacent(a, 3, &n1);
    CHECK_EQ_INT(n1, 1);
    CHECK_EQ_INT(r1[0], 8);

    int b[] = {1, 2, 3};
    int n2 = 0;
    long long *r2 = mergeAdjacent(b, 3, &n2);
    CHECK_EQ_INT(n2, 3);
    CHECK_EQ_INT(r2[0], 1);
    CHECK_EQ_INT(r2[1], 2);
    CHECK_EQ_INT(r2[2], 3);

    int c[] = {4, 4, 4, 4};
    int n3 = 0;
    long long *r3 = mergeAdjacent(c, 4, &n3);
    CHECK_EQ_INT(n3, 1);
    CHECK_EQ_INT(r3[0], 16);

    int d[] = {1, 1, 1};
    int n4 = 0;
    long long *r4 = mergeAdjacent(d, 3, &n4);
    CHECK_EQ_INT(n4, 2);
    CHECK_EQ_INT(r4[0], 2);
    CHECK_EQ_INT(r4[1], 1);

    puts("3834. Merge Adjacent Equal Elements: OK");
    return 0;
}