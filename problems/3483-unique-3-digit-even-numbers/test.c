#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int totalNumbers(int *digits, int digitsSize);

int main(void)
{
    int d1[] = {1, 2, 3};
    CHECK_EQ_INT(totalNumbers(d1, 3), 2);

    int d2[] = {2, 2, 2};
    CHECK_EQ_INT(totalNumbers(d2, 3), 1);

    int d3[] = {0, 0, 0};
    CHECK_EQ_INT(totalNumbers(d3, 3), 0);

    int d4[] = {1, 1, 2};
    CHECK_EQ_INT(totalNumbers(d4, 3), 1);

    int d5[] = {0, 2, 2};
    CHECK_EQ_INT(totalNumbers(d5, 3), 2);

    puts("3483. Unique 3-Digit Even Numbers: OK");
    return 0;
}
