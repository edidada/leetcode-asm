#include "test_util.h"

long long maximumAlternatingSum(int *nums, int numsSize);

int main(void)
{
    int a[] = {1, 2, 3};
    int b[] = {1, -1, 2, -2, 3, -3};
    int c[] = {5};
    int d[] = {-4, 4};

    CHECK(maximumAlternatingSum(a, 3) == 12LL);
    CHECK(maximumAlternatingSum(b, 6) == 16LL);
    CHECK(maximumAlternatingSum(c, 1) == 25LL);
    CHECK(maximumAlternatingSum(d, 2) == 0LL);

    puts("3727. Maximum Alternating Sum of Squares: OK");
    return 0;
}
