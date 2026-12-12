#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

long long maximumTotalDamage(int *power, int powerSize);

int main(void)
{
    int a1[] = {1, 1, 3, 4};
    int a2[] = {7, 1, 6, 6};
    int a3[] = {5};
    int a4[] = {1, 2, 3};
    int a5[] = {1, 2, 4};
    int a6[] = {1, 1, 1, 1};

    CHECK_EQ_INT(maximumTotalDamage(a1, 4), 6);
    CHECK_EQ_INT(maximumTotalDamage(a2, 4), 13);
    CHECK_EQ_INT(maximumTotalDamage(a3, 1), 5);
    CHECK_EQ_INT(maximumTotalDamage(a4, 3), 3);
    CHECK_EQ_INT(maximumTotalDamage(a5, 3), 5);
    CHECK_EQ_INT(maximumTotalDamage(a6, 4), 4);
    CHECK_EQ_INT(maximumTotalDamage(a1, 0), 0);

    puts("3186. Maximum Total Damage With Spell Casting: OK");
    return 0;
}
