#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

long long pickGifts(int *gifts, int giftsSize, int k);

int main(void)
{
    int a[] = {25, 64, 9, 4, 100};
    CHECK_EQ_INT(pickGifts(a, 5, 4), 29);

    int b[] = {1, 1, 1, 1};
    CHECK_EQ_INT(pickGifts(b, 4, 4), 4);

    int c[] = {100};
    CHECK_EQ_INT(pickGifts(c, 1, 1), 10);

    int d[] = {1, 2, 3};
    CHECK_EQ_INT(pickGifts(d, 3, 10), 3);

    int e[] = {1000000000};
    CHECK_EQ_INT(pickGifts(e, 1, 1), 31622);

    puts("2558. Take Gifts From the Richest Pile: OK");
    return 0;
}
