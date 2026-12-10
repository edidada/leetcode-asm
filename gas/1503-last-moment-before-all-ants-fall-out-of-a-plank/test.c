#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int getLastMoment(int n, int *left, int leftSize, int *right, int rightSize);

int main(void)
{
    int l1[] = {4, 3};
    int r1[] = {0, 1};
    CHECK_EQ_INT(getLastMoment(4, l1, 2, r1, 2), 4);

    int r2[] = {0, 1, 2, 3, 4, 5, 6, 7};
    CHECK_EQ_INT(getLastMoment(7, NULL, 0, r2, 8), 7);

    int l3[] = {0, 1, 2, 3, 4, 5, 6, 7};
    CHECK_EQ_INT(getLastMoment(7, l3, 8, NULL, 0), 7);

    int l4[] = {1};
    int r4[] = {4};
    CHECK_EQ_INT(getLastMoment(5, l4, 1, r4, 1), 1);

    puts("1503. Last Moment Before All Ants Fall Out of a Plank: OK");
    return 0;
}
