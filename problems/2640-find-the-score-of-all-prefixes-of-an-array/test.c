#include <stdbool.h>
#include <stdint.h>

#include "test_util.h"

long long *findPrefixScore(int *nums, int numsSize, int *returnSize);

static void check_case(int *nums, int n, const long long *expected)
{
    int return_size = -1;
    long long *result = findPrefixScore(nums, n, &return_size);
    CHECK_EQ_INT(return_size, n);
    for (int i = 0; i < n; ++i) {
        CHECK_EQ_INT(result[i], expected[i]);
    }
}

int main(void)
{
    int a1[] = {2, 3, 7, 5, 10};
    long long e1[] = {4, 10, 24, 36, 56};
    check_case(a1, 5, e1);

    int a2[] = {1, 2, 3, 4, 5};
    long long e2[] = {2, 6, 12, 20, 30};
    check_case(a2, 5, e2);

    int a3[] = {5};
    long long e3[] = {10};
    check_case(a3, 1, e3);

    int a4[] = {1, 1, 1};
    long long e4[] = {2, 4, 6};
    check_case(a4, 3, e4);

    puts("2640. Find the Score of All Prefixes of an Array: OK");
    return 0;
}
