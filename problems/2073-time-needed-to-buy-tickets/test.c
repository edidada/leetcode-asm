#include <stdbool.h>
#include <stdint.h>

#include "test_util.h"

int timeRequiredToBuy(int *tickets, int ticketsSize, int k);

int main(void)
{
    int a1[] = {2, 3, 2};
    CHECK_EQ_INT(timeRequiredToBuy(a1, 3, 2), 6);

    int a2[] = {5, 1, 1, 1};
    CHECK_EQ_INT(timeRequiredToBuy(a2, 4, 0), 8);

    int a3[] = {1, 1, 1, 1};
    CHECK_EQ_INT(timeRequiredToBuy(a3, 4, 0), 1);

    int a4[] = {2, 3, 2};
    CHECK_EQ_INT(timeRequiredToBuy(a4, 3, 1), 7);

    int a5[] = {1};
    CHECK_EQ_INT(timeRequiredToBuy(a5, 1, 0), 1);

    int a6[] = {3, 2, 1};
    CHECK_EQ_INT(timeRequiredToBuy(a6, 3, 2), 3);

    puts("2073. Time Needed to Buy Tickets: OK");
    return 0;
}
