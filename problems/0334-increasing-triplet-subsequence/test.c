#include "test_util.h"

int increasingTriplet(int *nums, int n);

int main(void)
{
    int a[] = {1, 2, 3, 4, 5};
    CHECK_EQ_INT(increasingTriplet(a, 5), 1);

    int b[] = {5, 4, 3, 2, 1};
    CHECK_EQ_INT(increasingTriplet(b, 5), 0);

    int c[] = {2, 1, 5, 0, 4, 6};
    CHECK_EQ_INT(increasingTriplet(c, 6), 1);

    int d[] = {1, 1, 1};
    CHECK_EQ_INT(increasingTriplet(d, 3), 0);

    int e[] = {1, 2};
    CHECK_EQ_INT(increasingTriplet(e, 2), 0);

    puts("334. Increasing Triplet Subsequence: OK");
    return 0;
}
