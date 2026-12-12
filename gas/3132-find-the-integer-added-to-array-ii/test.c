#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int minimumAddedInteger(int *nums1, int nums1Size, int *nums2, int nums2Size);

int main(void)
{
    int a1[] = {4, 20, 16, 12, 8};
    int b1[] = {14, 18, 10};
    CHECK_EQ_INT(minimumAddedInteger(a1, 5, b1, 3), -2);

    int a2[] = {1, 2, 3, 4, 5};
    int b2[] = {3, 4, 5};
    CHECK_EQ_INT(minimumAddedInteger(a2, 5, b2, 3), 0);

    int a3[] = {1, 2, 100};
    int b3[] = {100};
    CHECK_EQ_INT(minimumAddedInteger(a3, 3, b3, 1), 0);

    int a4[] = {5, 5, 5};
    int b4[] = {1};
    CHECK_EQ_INT(minimumAddedInteger(a4, 3, b4, 1), -4);

    puts("3132. Find the Integer Added to Array II: OK");
    return 0;
}
