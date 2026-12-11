#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

long long repairCars(int *ranks, int ranksSize, int cars);

int main(void)
{
    int a[] = {4, 2, 3, 1};
    CHECK_EQ_INT(repairCars(a, 4, 10), 16);

    int b[] = {5, 1, 8};
    CHECK_EQ_INT(repairCars(b, 3, 6), 16);

    int c[] = {1, 1};
    CHECK_EQ_INT(repairCars(c, 2, 4), 4);

    int d[] = {3};
    CHECK_EQ_INT(repairCars(d, 1, 3), 27);

    int e[] = {1};
    CHECK_EQ_INT(repairCars(e, 1, 1), 1);

    puts("2594. Minimum Time to Repair Cars: OK");
    return 0;
}
