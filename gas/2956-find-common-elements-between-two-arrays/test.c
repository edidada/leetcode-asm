#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int *findIntersectionValues(int *nums1, int nums1Size,
                            int *nums2, int nums2Size, int *returnSize);

static void check_case(int *n1, int s1, int *n2, int s2, int e1, int e2)
{
    int return_size = -1;
    int *res = findIntersectionValues(n1, s1, n2, s2, &return_size);
    int expected[2] = {e1, e2};
    CHECK_EQ_INT(return_size, 2);
    CHECK(res != NULL);
    CHECK_INT_ARRAY(res, expected, 2);
}

int main(void)
{
    int a1[] = {4, 3, 2, 3, 1};
    int a2[] = {2, 2, 5, 2, 3, 6};
    check_case(a1, 5, a2, 6, 3, 4);

    int b1[] = {3, 4, 2, 3};
    int b2[] = {1, 5};
    check_case(b1, 4, b2, 2, 0, 0);

    int c1[] = {1, 2, 3};
    int c2[] = {1, 2, 3};
    check_case(c1, 3, c2, 3, 3, 3);

    int d1[] = {1};
    int d2[] = {1};
    check_case(d1, 1, d2, 1, 1, 1);

    puts("2956. Find Common Elements Between Two Arrays: OK");
    return 0;
}
