#include "test_util.h"

int largestPerimeter(int *nums, int numsSize);

int main(void)
{
    int a1[] = {2, 1, 2};
    CHECK_EQ_INT(largestPerimeter(a1, 3), 5);

    int a2[] = {1, 2, 1};
    CHECK_EQ_INT(largestPerimeter(a2, 3), 0);

    int a3[] = {3, 6, 2, 3};
    CHECK_EQ_INT(largestPerimeter(a3, 4), 8);

    int a4[] = {1, 1, 1, 1};
    CHECK_EQ_INT(largestPerimeter(a4, 4), 3);

    puts("976. Largest Perimeter Triangle: OK");
    return 0;
}
