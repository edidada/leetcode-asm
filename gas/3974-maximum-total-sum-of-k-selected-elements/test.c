#include <stdbool.h>
#include "test_util.h"

long long maxSum(int *nums, int numsSize, int k, int mul);

int main(void)
{
    int a[] = {6, 1, 2, 9};
    CHECK(maxSum(a, 4, 3, 2) == 26);

    int b[] = {3, 7, 5, 2};
    CHECK(maxSum(b, 4, 2, 4) == 43);

    int c[] = {1, 1, 1};
    CHECK(maxSum(c, 3, 3, 1) == 3);

    int d[] = {5};
    CHECK(maxSum(d, 1, 1, 100) == 500);

    int e[] = {2, 2, 2};
    CHECK(maxSum(e, 3, 2, -5) == 4);

    puts("3974. Maximum Total Sum of K Selected Elements: OK");
    return 0;
}