#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int fillCups(int *amount, int amountSize);

int main(void)
{
    int a1[] = {1, 4, 2};
    CHECK_EQ_INT(fillCups(a1, 3), 4);

    int a2[] = {5, 4, 4};
    CHECK_EQ_INT(fillCups(a2, 3), 7);

    int a3[] = {5, 0, 0};
    CHECK_EQ_INT(fillCups(a3, 3), 5);

    int a4[] = {0, 0, 0};
    CHECK_EQ_INT(fillCups(a4, 3), 0);

    int a5[] = {1, 1, 1};
    CHECK_EQ_INT(fillCups(a5, 3), 2);

    int a6[] = {0, 1, 0};
    CHECK_EQ_INT(fillCups(a6, 3), 1);

    puts("2335. Minimum Amount of Time to Fill Cups: OK");
    return 0;
}
