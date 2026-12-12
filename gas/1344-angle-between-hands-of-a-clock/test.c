#include <stdbool.h>
#include <math.h>
#include "test_util.h"

double angleClock(int hour, int minutes);

static int near(double a, double b)
{
    double d = a - b;
    if (d < 0) d = -d;
    return d <= 1e-6;
}

int main(void)
{
    CHECK(near(angleClock(12, 30), 165.0));
    CHECK(near(angleClock(3, 30), 75.0));
    CHECK(near(angleClock(3, 15), 7.5));
    CHECK(near(angleClock(12, 0), 0.0));
    CHECK(near(angleClock(6, 0), 180.0));
    CHECK(near(angleClock(1, 5), 2.5));

    puts("1344. Angle Between Hands of a Clock: OK");
    return 0;
}