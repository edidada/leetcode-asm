#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int numberOfPairs(int *nums1, int nums1Size,
                  int *nums2, int nums2Size, int k);

int main(void)
{
    int a1[] = {1, 3, 4};
    int b1[] = {1, 3, 4};
    CHECK_EQ_INT(numberOfPairs(a1, 3, b1, 3, 1), 5);

    int a2[] = {1, 2, 4, 12};
    int b2[] = {2, 4};
    CHECK_EQ_INT(numberOfPairs(a2, 4, b2, 2, 3), 2);

    int a3[] = {1};
    int b3[] = {1};
    CHECK_EQ_INT(numberOfPairs(a3, 1, b3, 1, 1), 1);

    puts("3162. Find the Number of Good Pairs I: OK");
    return 0;
}
