#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int minimizedMaximum(int n, int *quantities, int quantitiesSize);

int main(void)
{
    int a1[] = {11, 6};
    CHECK_EQ_INT(minimizedMaximum(6, a1, 2), 3);

    int a2[] = {15, 10, 10};
    CHECK_EQ_INT(minimizedMaximum(7, a2, 3), 5);

    int a3[] = {100000};
    CHECK_EQ_INT(minimizedMaximum(1, a3, 1), 100000);

    int a4[] = {1, 1, 1, 1};
    CHECK_EQ_INT(minimizedMaximum(4, a4, 4), 1);

    int a5[] = {2, 2, 2};
    CHECK_EQ_INT(minimizedMaximum(3, a5, 3), 2);

    int a6[] = {1, 2, 3, 4, 5};
    CHECK_EQ_INT(minimizedMaximum(10, a6, 5), 2);

    puts("2064. Minimized Maximum of Products Distributed to Any Store: OK");
    return 0;
}
