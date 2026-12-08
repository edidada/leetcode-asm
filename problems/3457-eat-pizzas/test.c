#include <stdbool.h>
#include <stdint.h>

#include "test_util.h"

long long maxWeight(int *pizzas, int pizzasSize);

int main(void)
{
    int a1[] = {1, 2, 3, 4, 5, 6, 7, 8};
    CHECK_EQ_INT(maxWeight(a1, 8), 14);

    int a2[] = {2, 1, 1, 1, 1, 1, 1, 1};
    CHECK_EQ_INT(maxWeight(a2, 8), 3);

    int a3[] = {1, 1, 1, 1};
    CHECK_EQ_INT(maxWeight(a3, 4), 1);

    int a4[] = {10, 10, 10, 10};
    CHECK_EQ_INT(maxWeight(a4, 4), 10);

    int a5[] = {1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12};
    CHECK_EQ_INT(maxWeight(a5, 12), 32);

    puts("3457. Eat Pizzas!: OK");
    return 0;
}
