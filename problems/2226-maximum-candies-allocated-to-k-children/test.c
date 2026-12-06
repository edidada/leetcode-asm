#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int maximumCandies(int *candies, int candiesSize, long long k);

int main(void)
{
    int a1[] = {5, 8, 6};
    CHECK_EQ_INT(maximumCandies(a1, 3, 3LL), 5);

    int a2[] = {2, 5};
    CHECK_EQ_INT(maximumCandies(a2, 2, 11LL), 0);

    int a3[] = {1, 1, 1};
    CHECK_EQ_INT(maximumCandies(a3, 3, 3LL), 1);
    CHECK_EQ_INT(maximumCandies(a3, 3, 4LL), 0);

    int a4[] = {4, 7, 8};
    CHECK_EQ_INT(maximumCandies(a4, 3, 3LL), 4);

    int a5[] = {10000000, 10000000};
    CHECK_EQ_INT(maximumCandies(a5, 2, 20000000LL), 1);

    puts("2226. Maximum Candies Allocated to K Children: OK");
    return 0;
}
