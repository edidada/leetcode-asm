#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int buyChoco(int *prices, int pricesSize, int money);

int main(void)
{
    int a1[] = {1, 2, 2};
    CHECK_EQ_INT(buyChoco(a1, 3, 3), 0);

    int a2[] = {3, 2, 3};
    CHECK_EQ_INT(buyChoco(a2, 3, 3), 3);

    int a3[] = {1, 2, 3};
    CHECK_EQ_INT(buyChoco(a3, 3, 3), 0);

    int a4[] = {98, 54, 6, 34, 66, 63, 52, 39};
    CHECK_EQ_INT(buyChoco(a4, 8, 62), 22);

    int a5[] = {1, 1};
    CHECK_EQ_INT(buyChoco(a5, 2, 1), 1);

    int a6[] = {5, 5, 5};
    CHECK_EQ_INT(buyChoco(a6, 3, 9), 9);

    puts("2706. Buy Two Chocolates: OK");
    return 0;
}
