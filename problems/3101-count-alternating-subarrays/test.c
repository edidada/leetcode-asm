#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

long long countAlternatingSubarrays(int *nums, int numsSize);

int main(void)
{
    int a1[] = {0, 1, 1, 1};
    CHECK_EQ_INT(countAlternatingSubarrays(a1, 4), 5);

    int a2[] = {1, 0, 1, 0};
    CHECK_EQ_INT(countAlternatingSubarrays(a2, 4), 10);

    int a3[] = {1, 1, 1};
    CHECK_EQ_INT(countAlternatingSubarrays(a3, 3), 3);

    int a4[] = {0, 1, 0, 1, 0};
    CHECK_EQ_INT(countAlternatingSubarrays(a4, 5), 15);

    int a5[] = {1};
    CHECK_EQ_INT(countAlternatingSubarrays(a5, 1), 1);

    puts("3101. Count Alternating Subarrays: OK");
    return 0;
}
