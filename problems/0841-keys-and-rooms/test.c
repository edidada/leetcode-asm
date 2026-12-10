#include <stdbool.h>
#include "test_util.h"

bool canVisitAllRooms(int **rooms, int roomsSize, int *roomsColSize);

int main(void)
{
    int a0[1] = {1}, a1[1] = {2}, a2[1] = {3}, a3[1] = {0};
    int *r1[4] = {a0, a1, a2, a3};
    int cs1[4] = {1, 1, 1, 0};
    CHECK_EQ_INT(canVisitAllRooms(r1, 4, cs1), 1);

    int b0[2] = {1, 3}, b1[3] = {3, 0, 1}, b2[1] = {2}, b3[1] = {0};
    int *r2[4] = {b0, b1, b2, b3};
    int cs2[4] = {2, 3, 1, 1};
    CHECK_EQ_INT(canVisitAllRooms(r2, 4, cs2), 0);

    int c0[1] = {1}, c1[1] = {2}, c2[1] = {0};
    int *r3[3] = {c0, c1, c2};
    int cs3[3] = {1, 1, 0};
    CHECK_EQ_INT(canVisitAllRooms(r3, 3, cs3), 1);
    puts("841. Keys and Rooms: OK");
    return 0;
}