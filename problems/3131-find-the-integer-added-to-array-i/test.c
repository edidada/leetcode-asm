#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int addedInteger(int *nums1, int nums1Size, int *nums2, int nums2Size);

int main(void)
{
    int a1[] = {2, 6, 4};
    int b1[] = {9, 7, 5};
    CHECK_EQ_INT(addedInteger(a1, 3, b1, 3), 3);

    int a2[] = {10};
    int b2[] = {5};
    CHECK_EQ_INT(addedInteger(a2, 1, b2, 1), -5);

    int a3[] = {1, 2, 3};
    int b3[] = {4, 5, 6};
    CHECK_EQ_INT(addedInteger(a3, 3, b3, 3), 3);

    puts("3131. Find the Integer Added to Array I: OK");
    return 0;
}
