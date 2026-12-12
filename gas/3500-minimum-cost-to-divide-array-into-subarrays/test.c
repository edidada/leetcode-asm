#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

long long minimumCost(int *nums, int numsSize, int *cost, int costSize, int k);

int main(void)
{
    int n1[] = {3, 1, 4};
    int c1[] = {4, 6, 6};
    CHECK_EQ_INT(minimumCost(n1, 3, c1, 3, 1), 110);

    int n2[] = {4, 8, 5, 1, 14, 2, 2, 12, 1};
    int c2[] = {7, 2, 8, 4, 2, 2, 1, 1, 2};
    CHECK_EQ_INT(minimumCost(n2, 9, c2, 9, 7), 985);

    int n3[] = {1};
    int c3[] = {2};
    CHECK_EQ_INT(minimumCost(n3, 1, c3, 1, 5), 12);

    int n4[] = {1, 1};
    int c4[] = {1, 1};
    CHECK_EQ_INT(minimumCost(n4, 2, c4, 2, 0), 3);

    puts("3500. Minimum Cost to Divide Array Into Subarrays: OK");
    return 0;
}
