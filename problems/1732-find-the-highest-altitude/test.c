#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int largestAltitude(int *gain, int gainSize);

int main(void)
{
    int g1[] = {-5, 1, 5, 0, -7};
    CHECK_EQ_INT(largestAltitude(g1, 5), 1);

    int g2[] = {-4, -3, -2, -1, 4, 3, 2};
    CHECK_EQ_INT(largestAltitude(g2, 7), 0);

    int g3[] = {1, 2, 3};
    CHECK_EQ_INT(largestAltitude(g3, 3), 6);

    int g4[] = {-1, -1, -1};
    CHECK_EQ_INT(largestAltitude(g4, 3), 0);

    int g5[] = {44};
    CHECK_EQ_INT(largestAltitude(g5, 1), 44);

    int g6[] = {1, -1, 1, -1};
    CHECK_EQ_INT(largestAltitude(g6, 4), 1);

    int g7[] = {0};
    CHECK_EQ_INT(largestAltitude(g7, 0), 0);

    puts("1732. Find the Highest Altitude: OK");
    return 0;
}
