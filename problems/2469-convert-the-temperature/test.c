#include <stdbool.h>
#include "test_util.h"

double *convertTemperature(double celsius, int *returnSize);

static bool near(double a, double b)
{
    double d = a - b;
    if (d < 0)
        d = -d;
    return d < 1e-5;
}

int main(void)
{
    int rs = 0;
    double *a = convertTemperature(36.50, &rs);
    CHECK_EQ_INT(rs, 2);
    CHECK(near(a[0], 309.65));
    CHECK(near(a[1], 97.70));

    double *b = convertTemperature(122.11, &rs);
    CHECK(near(b[0], 395.26));
    CHECK(near(b[1], 251.798));

    double *c = convertTemperature(0.0, &rs);
    CHECK(near(c[0], 273.15));
    CHECK(near(c[1], 32.0));

    puts("2469. Convert the Temperature: OK");
    return 0;
}