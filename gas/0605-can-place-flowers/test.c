#include "leetcode.h"
#include "test_util.h"

int main(void)
{
    int a1[] = {1, 0, 0, 0, 1};
    CHECK(canPlaceFlowers(a1, 5, 1));
    CHECK(!canPlaceFlowers(a1, 5, 2));

    int a2[] = {1, 0, 0, 0, 1};
    CHECK(!canPlaceFlowers(a2, 5, 2));

    int a3[] = {1, 0, 0, 0, 0, 1};
    CHECK(canPlaceFlowers(a3, 6, 1));

    int a4[] = {0, 0, 1, 0, 1};
    CHECK(canPlaceFlowers(a4, 5, 1));

    int a5[] = {1, 0, 1};
    CHECK(!canPlaceFlowers(a5, 3, 1));

    int a6[] = {0};
    CHECK(canPlaceFlowers(a6, 1, 1));

    int a7[] = {1};
    CHECK(!canPlaceFlowers(a7, 1, 1));

    puts("605. Can Place Flowers: OK");
    return 0;
}
