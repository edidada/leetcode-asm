#include "test_util.h"

int kIncreasing(int *arr, int arrSize, int k);

int main(void)
{
    int a[] = {5, 4, 3, 2, 1};
    CHECK_EQ_INT(kIncreasing(a, 5, 1), 4);

    int b[] = {4, 1, 5, 2, 6, 2};
    CHECK_EQ_INT(kIncreasing(b, 6, 2), 0);

    int c[] = {4, 1, 5, 2, 6, 2};
    CHECK_EQ_INT(kIncreasing(c, 6, 3), 2);

    int d[] = {1, 2, 3, 4};
    CHECK_EQ_INT(kIncreasing(d, 4, 2), 0);

    int e[] = {2, 2, 2, 2};
    CHECK_EQ_INT(kIncreasing(e, 4, 3), 0);

    puts("2111. Minimum Operations to Make the Array K-Increasing: OK");
    return 0;
}
