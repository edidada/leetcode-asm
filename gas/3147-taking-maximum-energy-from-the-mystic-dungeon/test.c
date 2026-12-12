#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int maximumEnergy(int *energy, int energySize, int k);

int main(void)
{
    int a[] = {5, 2, -10, -5, 1};
    CHECK_EQ_INT(maximumEnergy(a, 5, 3), 3);

    int b[] = {-2, -3, -1};
    CHECK_EQ_INT(maximumEnergy(b, 3, 2), -1);

    int c[] = {1, -2, 3, -4, 5};
    CHECK_EQ_INT(maximumEnergy(c, 5, 1), 5);

    int d[] = {7};
    CHECK_EQ_INT(maximumEnergy(d, 1, 1), 7);

    puts("3147. Taking Maximum Energy From the Mystic Dungeon: OK");
    return 0;
}
