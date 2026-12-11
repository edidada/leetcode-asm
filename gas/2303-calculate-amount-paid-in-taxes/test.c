#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

double calculateTax(int **brackets, int bracketsSize, int *bracketsColSize,
                    int income);

static void check_near(double got, double want)
{
    double diff = got - want;
    if (diff < 0) {
        diff = -diff;
    }
    CHECK(diff < 1e-9);
}

int main(void)
{
    int b1[] = {3, 50};
    int b2[] = {7, 10};
    int b3[] = {12, 25};
    int *br1[] = {b1, b2, b3};
    int c1[] = {2, 2, 2};
    check_near(calculateTax(br1, 3, c1, 10), 2.65);

    int d1[] = {1, 0};
    int d2[] = {4, 25};
    int d3[] = {5, 50};
    int *br2[] = {d1, d2, d3};
    int c2[] = {2, 2, 2};
    check_near(calculateTax(br2, 3, c2, 2), 0.25);

    int e1[] = {2, 50};
    int *br3[] = {e1};
    int c3[] = {2};
    check_near(calculateTax(br3, 1, c3, 1), 0.5);

    int f1[] = {1, 10};
    int *br4[] = {f1};
    int c4[] = {2};
    check_near(calculateTax(br4, 1, c4, 1), 0.1);

    puts("2303. Calculate Amount Paid in Taxes: OK");
    return 0;
}
