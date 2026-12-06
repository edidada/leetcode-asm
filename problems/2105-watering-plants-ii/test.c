#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int minimumRefill(int *plants, int plantsSize, int capacityA, int capacityB);

int main(void)
{
    int a1[] = {2, 2, 3, 3};
    CHECK_EQ_INT(minimumRefill(a1, 4, 5, 5), 1);

    int a2[] = {2, 2, 3, 3};
    CHECK_EQ_INT(minimumRefill(a2, 4, 3, 4), 2);

    int a3[] = {5};
    CHECK_EQ_INT(minimumRefill(a3, 1, 5, 5), 0);

    int a4[] = {1, 2, 3, 4, 5};
    CHECK_EQ_INT(minimumRefill(a4, 5, 5, 5), 2);

    int a5[] = {1};
    CHECK_EQ_INT(minimumRefill(a5, 1, 1, 1), 0);

    puts("2105. Watering Plants II: OK");
    return 0;
}
