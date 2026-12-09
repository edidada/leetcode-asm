#include <stdbool.h>
#include "test_util.h"

int maxIceCream(int *costs, int costsSize, int coins);

int main(void)
{
    int a[] = {1, 3, 2, 4, 1};
    CHECK_EQ_INT(maxIceCream(a, 5, 7), 4);

    int b[] = {10, 6, 8, 7, 7, 8};
    CHECK_EQ_INT(maxIceCream(b, 6, 5), 0);

    int c[] = {1, 6, 3, 1, 2, 5};
    CHECK_EQ_INT(maxIceCream(c, 6, 20), 6);

    int d[] = {5, 5, 5};
    CHECK_EQ_INT(maxIceCream(d, 3, 10), 2);

    puts("1833. Maximum Ice Cream Bars: OK");
    return 0;
}