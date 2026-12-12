#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int *stableMountains(int *height, int heightSize, int threshold,
                     int *returnSize);

static void check_case(int *height, int n, int threshold,
                       int *expected, int expected_n)
{
    int return_size = -1;
    int *result = stableMountains(height, n, threshold, &return_size);
    CHECK_EQ_INT(return_size, expected_n);
    CHECK_INT_ARRAY(result, expected, expected_n);
}

int main(void)
{
    int a1[] = {1, 2, 3, 4, 5};
    int e1[] = {3, 4};
    check_case(a1, 5, 2, e1, 2);

    int a2[] = {10, 1, 10, 1, 10};
    int e2[] = {1, 3};
    check_case(a2, 5, 3, e2, 2);

    int a3[] = {5};
    check_case(a3, 1, 0, NULL, 0);

    puts("3285. Find Indices of Stable Mountains: OK");
    return 0;
}
