#include <stdbool.h>
#include <stdint.h>

#include "test_util.h"

long long *distance(int *nums, int numsSize, int *returnSize);

static void check_case(int *nums, int n, const long long *expected)
{
    int return_size = -1;
    long long *result = distance(nums, n, &return_size);
    CHECK_EQ_INT(return_size, n);
    for (int i = 0; i < n; ++i) {
        CHECK_EQ_INT(result[i], expected[i]);
    }
}

int main(void)
{
    int a1[] = {1, 3, 1, 1, 2};
    long long e1[] = {5, 0, 3, 4, 0};
    check_case(a1, 5, e1);

    int a2[] = {0, 5, 3};
    long long e2[] = {0, 0, 0};
    check_case(a2, 3, e2);

    int a3[] = {7, 7, 7};
    long long e3[] = {3, 2, 3};
    check_case(a3, 3, e3);

    int a4[] = {1};
    long long e4[] = {0};
    check_case(a4, 1, e4);

    int a5[] = {-1, 2, -1, 2};
    long long e5[] = {2, 2, 2, 2};
    check_case(a5, 4, e5);

    puts("2615. Sum of Distances: OK");
    return 0;
}
