#include <stdbool.h>
#include <stdint.h>

#include "test_util.h"

bool *checkArithmeticSubarrays(int *nums, int numsSize, int *l, int lSize,
                               int *r, int rSize, int *returnSize);

static void check_case(int *nums, int n, int *l, int *r, int qs,
                       const bool *expected)
{
    int return_size = -1;
    bool *result = checkArithmeticSubarrays(nums, n, l, qs, r, qs,
                                            &return_size);
    CHECK_EQ_INT(return_size, qs);
    for (int i = 0; i < qs; ++i)
        CHECK_EQ_INT(result[i], expected[i]);
}

int main(void)
{
    int n1[] = {4, 6, 5, 9, 3, 7};
    int l1[] = {0, 0, 2};
    int r1[] = {2, 3, 5};
    bool e1[] = {true, false, true};
    check_case(n1, 6, l1, r1, 3, e1);

    int n2[] = {1, 2};
    int l2[] = {0};
    int r2[] = {1};
    bool e2[] = {true};
    check_case(n2, 2, l2, r2, 1, e2);

    int n3[] = {1, 2, 4, 8};
    int l3[] = {0, 1};
    int r3[] = {3, 3};
    bool e3[] = {false, false};
    check_case(n3, 4, l3, r3, 2, e3);

    int n4[] = {1, 2, 3, 4};
    int l4[] = {0, 1};
    int r4[] = {2, 3};
    bool e4[] = {true, true};
    check_case(n4, 4, l4, r4, 2, e4);

    puts("1630. Arithmetic Subarrays: OK");
    return 0;
}
