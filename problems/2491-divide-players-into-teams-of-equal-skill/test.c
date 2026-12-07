#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

long long dividePlayers(int *skill, int skillSize);

int main(void)
{
    int a1[] = {3, 2, 5, 1, 3, 4};
    CHECK_EQ_INT(dividePlayers(a1, 6), 22);

    int a2[] = {3, 4};
    CHECK_EQ_INT(dividePlayers(a2, 2), 12);

    int a3[] = {1, 1, 2, 3};
    CHECK_EQ_INT(dividePlayers(a3, 4), -1);

    int a4[] = {1, 2, 3, 4};
    CHECK_EQ_INT(dividePlayers(a4, 4), 10);

    int a5[] = {5, 5, 5};
    CHECK_EQ_INT(dividePlayers(a5, 3), -1);

    int a6[] = {2, 2, 2, 2};
    CHECK_EQ_INT(dividePlayers(a6, 4), 8);

    int a7[] = {10, 20, 30, 40, 50, 60};
    CHECK_EQ_INT(dividePlayers(a7, 6), 2800);

    puts("2491. Divide Players Into Teams of Equal Skill: OK");
    return 0;
}
