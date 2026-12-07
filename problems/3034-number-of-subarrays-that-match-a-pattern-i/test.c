#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int countMatchingSubarrays(int *nums, int numsSize,
                           int *pattern, int patternSize);

int main(void)
{
    int n1[] = {1, 2, 3, 4, 5, 6};
    int p1[] = {1, 1};
    CHECK_EQ_INT(countMatchingSubarrays(n1, 6, p1, 2), 4);

    int n2[] = {5, 5, 5};
    int p2[] = {0, 0};
    CHECK_EQ_INT(countMatchingSubarrays(n2, 3, p2, 2), 1);

    int n3[] = {1, 3, 2, 4};
    int p3[] = {1, -1, 1};
    CHECK_EQ_INT(countMatchingSubarrays(n3, 4, p3, 3), 1);

    int n4[] = {1, 4, 4, 1, 3, 5};
    int p4[] = {1, 0, -1};
    CHECK_EQ_INT(countMatchingSubarrays(n4, 6, p4, 3), 1);

    puts("3034. Number of Subarrays That Match a Pattern I: OK");
    return 0;
}
