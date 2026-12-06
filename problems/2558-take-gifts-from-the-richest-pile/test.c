#include "test_util.h"

long long pickGifts(int *gifts, int giftsSize, int k);

int main(void)
{
    int a1[] = {25, 64, 9, 4, 100};
    CHECK(pickGifts(a1, 5, 4) == 29);

    int a2[] = {1, 1, 1, 1};
    CHECK(pickGifts(a2, 4, 4) == 4);

    int a3[] = {9, 4, 1};
    CHECK(pickGifts(a3, 3, 1) == 11);

    puts("2558. Take Gifts From the Richest Pile: OK");
    return 0;
}
