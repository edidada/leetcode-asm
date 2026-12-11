#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

long long minimumFuelCost(int **roads, int roadsSize, int *roadsColSize,
                          int seats);

int main(void)
{
    int r1a[] = {0, 1};
    int r1b[] = {0, 2};
    int r1c[] = {0, 3};
    int *roads1[] = {r1a, r1b, r1c};
    int col1[] = {2, 2, 2};
    CHECK_EQ_INT(minimumFuelCost(roads1, 3, col1, 5), 3);

    int r2a[] = {3, 1};
    int r2b[] = {3, 2};
    int r2c[] = {1, 0};
    int r2d[] = {0, 4};
    int r2e[] = {0, 5};
    int r2f[] = {4, 6};
    int *roads2[] = {r2a, r2b, r2c, r2d, r2e, r2f};
    int col2[] = {2, 2, 2, 2, 2, 2};
    CHECK_EQ_INT(minimumFuelCost(roads2, 6, col2, 2), 7);

    int r3a[] = {0, 1};
    int r3b[] = {0, 2};
    int r3c[] = {1, 3};
    int r3d[] = {1, 4};
    int *roads3[] = {r3a, r3b, r3c, r3d};
    int col3[] = {2, 2, 2, 2};
    CHECK_EQ_INT(minimumFuelCost(roads3, 4, col3, 5), 4);

    int r4a[] = {0, 1};
    int *roads4[] = {r4a};
    int col4[] = {2};
    CHECK_EQ_INT(minimumFuelCost(roads4, 1, col4, 1), 1);

    int r5a[] = {0, 1};
    int r5b[] = {1, 2};
    int r5c[] = {2, 3};
    int *roads5[] = {r5a, r5b, r5c};
    int col5[] = {2, 2, 2};
    CHECK_EQ_INT(minimumFuelCost(roads5, 3, col5, 3), 3);

    puts("2477. Minimum Fuel Cost to Report to the Capital: OK");
    return 0;
}
