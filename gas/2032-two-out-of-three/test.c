#include <stdbool.h>
#include <stdint.h>

#include "test_util.h"

int *twoOutOfThree(int *nums1, int nums1Size, int *nums2, int nums2Size,
                   int *nums3, int nums3Size, int *returnSize);

static void check_case(int *n1, int s1, int *n2, int s2, int *n3, int s3,
                       const int *expected, int expected_size)
{
    int return_size = -1;
    int *result = twoOutOfThree(n1, s1, n2, s2, n3, s3, &return_size);
    CHECK_EQ_INT(return_size, expected_size);
    CHECK_INT_ARRAY(result, expected, expected_size);
}

int main(void)
{
    int a1[] = {1, 1, 3, 2};
    int b1[] = {2, 3};
    int c1[] = {3};
    int e1[] = {2, 3};
    check_case(a1, 4, b1, 2, c1, 1, e1, 2);

    int a2[] = {3, 1};
    int b2[] = {2, 3};
    int c2[] = {1, 2};
    int e2[] = {1, 2, 3};
    check_case(a2, 2, b2, 2, c2, 2, e2, 3);

    int a3[] = {1, 2, 2};
    int b3[] = {4, 3, 3};
    int c3[] = {5};
    int e3[] = {0};
    check_case(a3, 3, b3, 3, c3, 1, e3, 0);

    int a4[] = {1, 2, 3};
    int b4[] = {1, 2, 3};
    int c4[] = {1, 2, 3};
    int e4[] = {1, 2, 3};
    check_case(a4, 3, b4, 3, c4, 3, e4, 3);

    int a5[] = {2};
    int b5[] = {2};
    int c5[] = {2};
    int e5[] = {2};
    check_case(a5, 1, b5, 1, c5, 1, e5, 1);

    int a6[] = {1, 2};
    int b6[] = {1, 2};
    int c6[] = {2, 3};
    int e6[] = {1, 2};
    check_case(a6, 2, b6, 2, c6, 2, e6, 2);

    puts("2032. Two Out of Three: OK");
    return 0;
}
