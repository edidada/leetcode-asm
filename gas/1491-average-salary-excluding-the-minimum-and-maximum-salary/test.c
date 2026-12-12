#include <stdbool.h>
#include "test_util.h"

double average(int *salary, int salarySize);

static bool near(double a, double b)
{
    double d = a - b;
    if (d < 0)
        d = -d;
    return d < 1e-5;
}

int main(void)
{
    int a[] = {4000, 3000, 1000, 2000};
    CHECK(near(average(a, 4), 2500.0));
    int b[] = {1000, 2000, 3000};
    CHECK(near(average(b, 3), 2000.0));
    int c[] = {8000, 9000, 2000, 3000, 6000, 1000};
    CHECK(near(average(c, 6), 4750.0));

    puts("1491. Average Salary Excluding the Minimum and Maximum: OK");
    return 0;
}