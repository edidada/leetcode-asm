#include <stdbool.h>
#include "test_util.h"

int nearestDrone(int **drones, int dronesSize, int *dronesColSize, int *target, int targetSize);

int main(void)
{
    int d0[] = {0, 0, 2}, d1[] = {1, 1, 5};
    int *a[] = {d0, d1};
    int ca[2] = {3, 3};
    int t0[] = {1, 1};
    CHECK_EQ_INT(nearestDrone(a, 2, ca, t0, 2), 1);

    int e0[] = {0, 0, 1}, e1[] = {5, 5, 10}, e2[] = {2, 1, 4};
    int *b[] = {e0, e1, e2};
    int cb[3] = {3, 3, 3};
    int t1[] = {2, 1};
    CHECK_EQ_INT(nearestDrone(b, 3, cb, t1, 2), 2);

    int f0[] = {0, 0, 1};
    int *c[] = {f0};
    int cc[1] = {3};
    int t2[] = {9, 9};
    CHECK_EQ_INT(nearestDrone(c, 1, cc, t2, 2), -1);

    puts("4024. Nearest Available Drone: OK");
    return 0;
}