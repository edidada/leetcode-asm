#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int wateringPlants(int *plants, int plantsSize, int capacity);

int main(void)
{
    int a1[] = {2, 2, 3, 3};
    CHECK_EQ_INT(wateringPlants(a1, 4, 5), 14);

    int a2[] = {1, 1, 1, 1};
    CHECK_EQ_INT(wateringPlants(a2, 4, 3), 10);

    int a3[] = {2, 2, 2};
    CHECK_EQ_INT(wateringPlants(a3, 3, 3), 9);

    int a4[] = {3, 2, 4, 2, 1};
    CHECK_EQ_INT(wateringPlants(a4, 5, 6), 17);

    int a5[] = {5};
    CHECK_EQ_INT(wateringPlants(a5, 1, 5), 1);

    puts("2079. Watering Plants: OK");
    return 0;
}
