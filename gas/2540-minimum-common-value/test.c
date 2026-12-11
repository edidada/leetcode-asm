#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int getCommon(int *nums1, int nums1Size, int *nums2, int nums2Size);

int main(void)
{
    int a1[] = {1, 2, 3};
    int b1[] = {2, 4};
    CHECK_EQ_INT(getCommon(a1, 3, b1, 2), 2);

    int a2[] = {1, 2, 3, 6};
    int b2[] = {2, 3, 4, 5};
    CHECK_EQ_INT(getCommon(a2, 4, b2, 4), 2);

    int a3[] = {1, 2, 3, 4};
    int b3[] = {5, 6, 7, 8};
    CHECK_EQ_INT(getCommon(a3, 4, b3, 4), -1);

    int a4[] = {1, 5, 9};
    int b4[] = {5, 9};
    CHECK_EQ_INT(getCommon(a4, 3, b4, 2), 5);

    int a5[] = {7};
    int b5[] = {7};
    CHECK_EQ_INT(getCommon(a5, 1, b5, 1), 7);

    puts("2540. Minimum Common Value: OK");
    return 0;
}
