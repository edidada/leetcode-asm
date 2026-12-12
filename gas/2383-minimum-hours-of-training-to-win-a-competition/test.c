#include "test_util.h"

int minNumberOfHours(int initialEnergy, int initialExperience, int *energy, int energySize,
                     int *experience, int experienceSize);

int main(void)
{
    int e1[] = {1, 4, 3, 2};
    int x1[] = {2, 6, 3, 1};
    CHECK_EQ_INT(minNumberOfHours(5, 3, e1, 4, x1, 4), 8);

    int e2[] = {1};
    int x2[] = {3};
    CHECK_EQ_INT(minNumberOfHours(2, 4, e2, 1, x2, 1), 0);

    int e3[] = {1, 1, 1, 1};
    int x3[] = {1, 1, 1, 1};
    CHECK_EQ_INT(minNumberOfHours(1, 1, e3, 4, x3, 4), 5);

    puts("2383. Minimum Hours of Training to Win a Competition: OK");
    return 0;
}
