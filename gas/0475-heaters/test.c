#include "test_util.h"

int findRadius(int *houses, int housesSize, int *heaters, int heatersSize);

int main(void)
{
    {
        int h[] = {1, 2, 3};
        int r[] = {2};
        CHECK_EQ_INT(findRadius(h, 3, r, 1), 1);
    }
    {
        int h[] = {1, 2, 3, 4};
        int r[] = {1, 4};
        CHECK_EQ_INT(findRadius(h, 4, r, 2), 1);
    }
    {
        int h[] = {1, 5};
        int r[] = {2};
        CHECK_EQ_INT(findRadius(h, 2, r, 1), 3);
    }
    {
        int h[] = {282475249, 6225303, 197035490};
        int r[] = {141010297};
        CHECK_EQ_INT(findRadius(h, 3, r, 1), 141464952);
    }

    puts("475. Heaters: OK");
    return 0;
}