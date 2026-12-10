#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

bool threeConsecutiveOdds(int *arr, int arrSize);

int main(void)
{
    int a1[] = {2, 6, 4, 1};
    CHECK(!threeConsecutiveOdds(a1, 4));

    int a2[] = {1, 2, 34, 3, 4, 5, 7, 23, 12};
    CHECK(threeConsecutiveOdds(a2, 9));

    int a3[] = {1, 2, 3, 4, 5, 6, 7};
    CHECK(!threeConsecutiveOdds(a3, 7));

    int a4[] = {1, 3, 5};
    CHECK(threeConsecutiveOdds(a4, 3));

    int a5[] = {1, 3};
    CHECK(!threeConsecutiveOdds(a5, 2));

    int a6[] = {1, 3, 5, 7};
    CHECK(threeConsecutiveOdds(a6, 4));

    int a7[] = {2, 2, 2, 2};
    CHECK(!threeConsecutiveOdds(a7, 4));

    int a8[] = {0};
    CHECK(!threeConsecutiveOdds(a8, 0));

    puts("1550. Three Consecutive Odds: OK");
    return 0;
}
