#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

long long minimumOperations(int *nums, int numsSize, int *target, int targetSize);

int main(void)
{
    int n1[] = {1, 3, 2};
    int t1[] = {2, 1, 2};
    CHECK_EQ_INT(minimumOperations(n1, 3, t1, 3), 3);

    int n2[] = {3, 5, 1, 2};
    int t2[] = {4, 6, 2, 4};
    CHECK_EQ_INT(minimumOperations(n2, 4, t2, 4), 2);

    int n3[] = {1};
    int t3[] = {10};
    CHECK_EQ_INT(minimumOperations(n3, 1, t3, 1), 9);

    int n4[] = {7, 7, 7};
    int t4[] = {7, 7, 7};
    CHECK_EQ_INT(minimumOperations(n4, 3, t4, 3), 0);

    int n5[] = {4, 3, 2, 1};
    int t5[] = {1, 2, 3, 4};
    CHECK_EQ_INT(minimumOperations(n5, 4, t5, 4), 6);

    puts("3229. Minimum Operations to Make Array Equal to Target: OK");
    return 0;
}
