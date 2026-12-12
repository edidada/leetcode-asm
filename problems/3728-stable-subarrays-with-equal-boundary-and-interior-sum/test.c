#include "test_util.h"

long long countStableSubarrays(int *capacity, int capacitySize);

int main(void)
{
    int a1[] = {9, 3, 3, 3, 9};
    CHECK_EQ_INT(countStableSubarrays(a1, 5), 2);

    int a2[] = {1, 2, 3, 4, 5};
    CHECK_EQ_INT(countStableSubarrays(a2, 5), 0);

    int a3[] = {-4, 4, 0, 0, -8, -4};
    CHECK_EQ_INT(countStableSubarrays(a3, 6), 1);

    int a4[] = {2, 2, 2, 2};
    CHECK_EQ_INT(countStableSubarrays(a4, 4), 2);

    puts("3728. Stable Subarrays With Equal Boundary and Interior Sum: OK");
    return 0;
}
