#include <stdbool.h>
#include "test_util.h"

int minOperations(int *nums, int numsSize, int *target, int targetSize);

int main(void)
{
    int n1[] = {1, 2, 3};
    int t1[] = {2, 1, 3};
    CHECK_EQ_INT(minOperations(n1, 3, t1, 3), 2);

    int n2[] = {1, 2, 3};
    int t2[] = {1, 2, 3};
    CHECK_EQ_INT(minOperations(n2, 3, t2, 3), 0);

    int n3[] = {1, 1, 1};
    int t3[] = {1, 2, 3};
    CHECK_EQ_INT(minOperations(n3, 3, t3, 3), 1);

    int n4[] = {5, 7, 5, 9};
    int t4[] = {1, 7, 2, 3};
    CHECK_EQ_INT(minOperations(n4, 4, t4, 4), 2);

    puts("3810. Minimum Operations to Reach Target Array: OK");
    return 0;
}