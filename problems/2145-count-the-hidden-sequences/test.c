#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int numberOfArrays(int *differences, int differencesSize, int lower, int upper);

int main(void)
{
    int d1[] = {1, -3, 4};
    CHECK_EQ_INT(numberOfArrays(d1, 3, 1, 6), 2);

    int d2[] = {3, -4, 5, 1, -2};
    CHECK_EQ_INT(numberOfArrays(d2, 5, -4, 5), 4);

    int d3[] = {4, -7, 2};
    CHECK_EQ_INT(numberOfArrays(d3, 3, 3, 6), 0);

    int d4[] = {1};
    CHECK_EQ_INT(numberOfArrays(d4, 1, 0, 3), 3);

    int d5[] = {0};
    CHECK_EQ_INT(numberOfArrays(d5, 0, 0, 0), 1);

    int d6[] = {-1000000000, 1000000000};
    CHECK_EQ_INT(numberOfArrays(d6, 2, -1000000000, 1000000000), 1000000001);

    puts("2145. Count the Hidden Sequences: OK");
    return 0;
}
