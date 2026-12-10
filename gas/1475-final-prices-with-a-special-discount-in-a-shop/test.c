#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int *finalPrices(int *prices, int pricesSize, int *returnSize);

static void check_case(int *prices, int n, int *expected)
{
    int return_size = -1;
    int *result = finalPrices(prices, n, &return_size);
    CHECK_EQ_INT(return_size, n);
    CHECK_INT_ARRAY(result, expected, n);
}

int main(void)
{
    int p1[] = {8, 4, 6, 2, 3};
    int e1[] = {4, 2, 4, 2, 3};
    check_case(p1, 5, e1);

    int p2[] = {1, 2, 3, 4, 5};
    int e2[] = {1, 2, 3, 4, 5};
    check_case(p2, 5, e2);

    int p3[] = {10, 1, 1, 6};
    int e3[] = {9, 0, 1, 6};
    check_case(p3, 4, e3);

    int p4[] = {5, 5, 5};
    int e4[] = {0, 0, 5};
    check_case(p4, 3, e4);

    int p5[] = {7};
    int e5[] = {7};
    check_case(p5, 1, e5);

    puts("1475. Final Prices With a Special Discount in a Shop: OK");
    return 0;
}
