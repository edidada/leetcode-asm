#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int maximumTastiness(int *price, int priceSize, int k);

int main(void)
{
    int a1[] = {13, 5, 1, 8, 21, 2};
    CHECK_EQ_INT(maximumTastiness(a1, 6, 3), 8);

    int a2[] = {1, 3, 1};
    CHECK_EQ_INT(maximumTastiness(a2, 3, 2), 2);

    int a3[] = {7, 7, 7, 7};
    CHECK_EQ_INT(maximumTastiness(a3, 4, 2), 0);

    int a4[] = {1, 2, 3, 4, 5};
    CHECK_EQ_INT(maximumTastiness(a4, 5, 2), 4);

    int a5[] = {1, 2, 3, 4, 5};
    CHECK_EQ_INT(maximumTastiness(a5, 5, 3), 2);

    int a6[] = {5, 5, 5};
    CHECK_EQ_INT(maximumTastiness(a6, 3, 3), 0);

    int a7[] = {42};
    CHECK_EQ_INT(maximumTastiness(a7, 1, 1), 0);

    puts("2517. Maximum Tastiness of Candy Basket: OK");
    return 0;
}
