#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

long long minDamage(int power, int *damage, int damageSize,
                    int *health, int healthSize);

int main(void)
{
    int d1[] = {1, 2, 3, 4};
    int h1[] = {4, 5, 6, 7};
    CHECK_EQ_INT(minDamage(4, d1, 4, h1, 4), 39);

    int d2[] = {1, 1, 1, 1};
    int h2[] = {5, 5, 5, 5};
    CHECK_EQ_INT(minDamage(1, d2, 4, h2, 4), 50);

    int d3[] = {10, 1};
    int h3[] = {3, 6};
    CHECK_EQ_INT(minDamage(2, d3, 2, h3, 2), 25);

    int d4[] = {5};
    int h4[] = {10};
    CHECK_EQ_INT(minDamage(3, d4, 1, h4, 1), 20);

    int d5[] = {10, 20};
    int h5[] = {2, 1};
    CHECK_EQ_INT(minDamage(1, d5, 2, h5, 2), 50);

    int d6[] = {1, 1};
    int h6[] = {1, 1};
    CHECK_EQ_INT(minDamage(1, d6, 2, h6, 2), 3);

    puts("3273. Minimum Amount of Damage Dealt to Bob: OK");
    return 0;
}
