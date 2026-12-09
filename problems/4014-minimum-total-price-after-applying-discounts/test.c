#include <stdbool.h>
#include "test_util.h"

double minPrice(int *prices, int pricesSize, int *discounts, int discountsSize);

static bool near(double a, double b)
{
    double d = a - b;
    if (d < 0)
        d = -d;
    return d < 1e-5;
}

int main(void)
{
    int p1[] = {100, 200};
    int d1[] = {10, 20};
    CHECK(near(minPrice(p1, 2, d1, 2), 250.0));   /* 200*0.8 + 100*0.9 */

    int p2[] = {10};
    int d2[] = {50, 90};
    CHECK(near(minPrice(p2, 1, d2, 2), 1.0));   /* 90 折扣优先 */

    int p3[] = {100, 50};
    int d3[] = {0};
    CHECK(near(minPrice(p3, 2, d3, 1), 150.0));   /* 0 折扣没有减免 */

    puts("4014. Minimum Total Price After Applying Discounts: OK");
    return 0;
}