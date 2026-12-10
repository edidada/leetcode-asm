#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int numTeams(int *rating, int ratingSize);

int main(void)
{
    int a1[] = {2, 5, 3, 4, 1};
    CHECK_EQ_INT(numTeams(a1, 5), 3);

    int a2[] = {2, 1, 3};
    CHECK_EQ_INT(numTeams(a2, 3), 0);

    int a3[] = {1, 2, 3, 4};
    CHECK_EQ_INT(numTeams(a3, 4), 4);

    int a4[] = {1, 2, 3};
    CHECK_EQ_INT(numTeams(a4, 3), 1);

    int a5[] = {3, 2, 1};
    CHECK_EQ_INT(numTeams(a5, 3), 1);

    int a6[] = {1, 1, 1};
    CHECK_EQ_INT(numTeams(a6, 3), 0);

    puts("1395. Count Number of Teams: OK");
    return 0;
}
