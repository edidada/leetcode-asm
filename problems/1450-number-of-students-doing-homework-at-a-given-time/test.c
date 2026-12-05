#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int busyStudent(int *startTime, int *endTime, int startTimeSize,
                int queryTime);

int main(void)
{
    int s1[] = {1, 2, 3};
    int e1[] = {3, 2, 7};
    CHECK_EQ_INT(busyStudent(s1, e1, 3, 4), 1);

    int s2[] = {4};
    int e2[] = {4};
    CHECK_EQ_INT(busyStudent(s2, e2, 1, 4), 1);
    CHECK_EQ_INT(busyStudent(s2, e2, 1, 5), 0);

    int s3[] = {1, 1, 1, 1};
    int e3[] = {2, 2, 2, 2};
    CHECK_EQ_INT(busyStudent(s3, e3, 4, 2), 4);

    int s4[] = {1, 2, 3, 4, 5};
    int e4[] = {10, 10, 10, 10, 10};
    CHECK_EQ_INT(busyStudent(s4, e4, 5, 5), 5);
    CHECK_EQ_INT(busyStudent(s4, e4, 5, 0), 0);

    puts("1450. Number of Students Doing Homework at a Given Time: OK");
    return 0;
}
