#include "test_util.h"

int minEatingSpeed(int *piles, int pilesSize, int h);

int main(void)
{
    int a[] = {3, 6, 7, 11};
    CHECK_EQ_INT(minEatingSpeed(a, 4, 8), 4);
    int b[] = {30, 11, 23, 4, 20};
    CHECK_EQ_INT(minEatingSpeed(b, 5, 5), 30);
    int c[] = {30, 11, 23, 4, 20};
    CHECK_EQ_INT(minEatingSpeed(c, 5, 6), 23);
    int d[] = {1};
    CHECK_EQ_INT(minEatingSpeed(d, 1, 1), 1);
    puts("875. Koko Eating Bananas: OK");
    return 0;
}