#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

long long largestPerimeter(int *nums, int numsSize);

int main(void)
{
    int a1[] = {5, 5, 5};
    CHECK_EQ_INT(largestPerimeter(a1, 3), 15);

    int a2[] = {1, 12, 1, 2, 5, 50, 3};
    CHECK_EQ_INT(largestPerimeter(a2, 7), 12);

    int a3[] = {5, 5, 50};
    CHECK_EQ_INT(largestPerimeter(a3, 3), -1);

    int a4[] = {1, 1, 1, 1};
    CHECK_EQ_INT(largestPerimeter(a4, 4), 4);

    int a5[] = {1, 2};
    CHECK_EQ_INT(largestPerimeter(a5, 2), -1);

    puts("2971. Find Polygon With the Largest Perimeter: OK");
    return 0;
}
