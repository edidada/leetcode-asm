#include "test_util.h"

int twoCitySchedCost(int **costs, int costsSize, int *costsColSize);

int main(void)
{
    int a[4][2] = {{10, 20}, {30, 200}, {400, 50}, {30, 20}};
    int *p1[4] = {a[0], a[1], a[2], a[3]};
    int c4[4] = {2, 2, 2, 2};
    CHECK_EQ_INT(twoCitySchedCost(p1, 4, c4), 110);

    int b[6][2] = {{259, 770}, {448, 54}, {926, 667}, {184, 139}, {840, 118}, {577, 469}};
    int *p2[6] = {b[0], b[1], b[2], b[3], b[4], b[5]};
    int c6[6] = {2, 2, 2, 2, 2, 2};
    CHECK_EQ_INT(twoCitySchedCost(p2, 6, c6), 1859);

    int e[2][2] = {{5, 1}, {1, 5}};
    int *p3[2] = {e[0], e[1]};
    CHECK_EQ_INT(twoCitySchedCost(p3, 2, c4), 2);
    puts("1029. Two City Scheduling: OK");
    return 0;
}