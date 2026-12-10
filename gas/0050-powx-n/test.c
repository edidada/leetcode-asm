#include "test_util.h"

double myPow(double x, int n);

int main(void)
{
    CHECK(myPow(2.0, 10) == 1024.0);
    CHECK(myPow(2.0, -2) == 0.25);
    CHECK(myPow(9.0, 0) == 1.0);
    CHECK(myPow(3.0, 4) == 81.0);
    CHECK(myPow(-2.0, 3) == -8.0);
    CHECK(myPow(1.5, 2) == 2.25);

    puts("50. Pow(x, n): OK");
    return 0;
}
