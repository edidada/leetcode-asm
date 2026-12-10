#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int *createTargetArray(int *nums, int numsSize, int *index, int indexSize,
                       int *returnSize);

static void check_case(int *nums, int n, int *index, int *expected)
{
    int return_size = -1;
    int *result = createTargetArray(nums, n, index, n, &return_size);
    CHECK_EQ_INT(return_size, n);
    CHECK_INT_ARRAY(result, expected, n);
}

int main(void)
{
    int n1[] = {0, 1, 2, 3, 4};
    int i1[] = {0, 1, 2, 2, 1};
    int e1[] = {0, 4, 1, 3, 2};
    check_case(n1, 5, i1, e1);

    int n2[] = {1, 2, 3, 4, 0};
    int i2[] = {0, 1, 2, 3, 0};
    int e2[] = {0, 1, 2, 3, 4};
    check_case(n2, 5, i2, e2);

    int n3[] = {1};
    int i3[] = {0};
    int e3[] = {1};
    check_case(n3, 1, i3, e3);

    int n4[] = {4, 2, 1, 3};
    int i4[] = {0, 0, 0, 0};
    int e4[] = {3, 1, 2, 4};
    check_case(n4, 4, i4, e4);

    puts("1389. Create Target Array in the Given Order: OK");
    return 0;
}
