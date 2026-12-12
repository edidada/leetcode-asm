#include "test_util.h"

int numOfMinutes(int n, int headID, int *manager, int managerSize,
                 int *informTime, int informTimeSize);

int main(void)
{
    int m1[] = {-1}, t1[] = {0};
    CHECK_EQ_INT(numOfMinutes(1, 0, m1, 1, t1, 1), 0);

    int m2[] = {2, 2, -1, 2, 2, 2}, t2[] = {0, 0, 1, 0, 0, 0};
    CHECK_EQ_INT(numOfMinutes(6, 2, m2, 6, t2, 6), 1);

    int m3[] = {1, 2, 3, 4, 5, 6, -1}, t3[] = {0, 6, 5, 4, 3, 2, 1};
    CHECK_EQ_INT(numOfMinutes(7, 6, m3, 7, t3, 7), 21);

    int m4[] = {-1, 0, 0, 1, 1, 2}, t4[] = {1, 2, 3, 4, 5, 6};
    CHECK_EQ_INT(numOfMinutes(6, 0, m4, 6, t4, 6), 4);
    puts("1376. Time Needed to Inform All Employees: OK");
    return 0;
}