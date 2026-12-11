#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int minimumCardPickup(int *cards, int cardsSize);

int main(void)
{
    int a1[] = {3, 4, 2, 3, 4, 7};
    CHECK_EQ_INT(minimumCardPickup(a1, 6), 4);

    int a2[] = {1, 0, 5, 3};
    CHECK_EQ_INT(minimumCardPickup(a2, 4), -1);

    int a3[] = {77, 77};
    CHECK_EQ_INT(minimumCardPickup(a3, 2), 2);

    int a4[] = {1, 2, 1};
    CHECK_EQ_INT(minimumCardPickup(a4, 3), 3);

    int a5[] = {95, 11, 8, 65, 5, 86, 8, 24, 95, 95};
    CHECK_EQ_INT(minimumCardPickup(a5, 10), 2);

    puts("2260. Minimum Consecutive Cards to Pick Up: OK");
    return 0;
}
