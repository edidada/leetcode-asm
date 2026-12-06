#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int badSensor(int *sensor1, int *sensor2, int n);

int main(void)
{
    int s1[] = {2, 3, 4, 5};
    int s2[] = {2, 1, 3, 4};
    CHECK_EQ_INT(badSensor(s1, s2, 4), 1);

    int s3[] = {2, 2, 2, 2, 2};
    int s4[] = {2, 2, 2, 2, 5};
    CHECK_EQ_INT(badSensor(s3, s4, 5), -1);

    int s5[] = {2, 3, 2, 2, 3, 2};
    int s6[] = {2, 3, 2, 3, 2, 7};
    CHECK_EQ_INT(badSensor(s5, s6, 6), 2);

    int s7[] = {1, 2, 3, 4, 5};
    int s8[] = {1, 2, 3, 4, 5};
    CHECK_EQ_INT(badSensor(s7, s8, 5), -1);

    int s9[] = {1, 3, 4, 5, 9};
    int s10[] = {1, 2, 3, 4, 5};
    CHECK_EQ_INT(badSensor(s9, s10, 5), 1);

    int s11[] = {1, 2, 3, 4, 5};
    int s12[] = {1, 3, 4, 5, 9};
    CHECK_EQ_INT(badSensor(s11, s12, 5), 2);

    puts("1826. Faulty Sensor: OK");
    return 0;
}
