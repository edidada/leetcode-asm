#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

char *triangleType(int *nums, int numsSize);

int main(void)
{
    int a1[] = {3, 3, 3};
    CHECK_STR_EQ(triangleType(a1, 3), "equilateral");

    int a2[] = {3, 4, 5};
    CHECK_STR_EQ(triangleType(a2, 3), "scalene");

    int a3[] = {2, 2, 3};
    CHECK_STR_EQ(triangleType(a3, 3), "isosceles");

    int a4[] = {1, 2, 3};
    CHECK_STR_EQ(triangleType(a4, 3), "none");

    int a5[] = {3, 4, 6};
    CHECK_STR_EQ(triangleType(a5, 3), "scalene");

    puts("3024. Type of Triangle: OK");
    return 0;
}
