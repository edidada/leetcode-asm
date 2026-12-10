#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

char slowestKey(int *releaseTimes, int releaseTimesSize, char *keysPressed);

int main(void)
{
    int t1[] = {9, 29, 49, 50};
    char k1[] = "cbcd";
    CHECK_EQ_INT(slowestKey(t1, 4, k1), 'c');

    int t2[] = {12, 23, 36, 46, 62};
    char k2[] = "spuda";
    CHECK_EQ_INT(slowestKey(t2, 5, k2), 'a');

    int t3[] = {1, 2};
    char k3[] = "ba";
    CHECK_EQ_INT(slowestKey(t3, 2, k3), 'b');

    int t4[] = {5};
    char k4[] = "z";
    CHECK_EQ_INT(slowestKey(t4, 1, k4), 'z');

    int t5[] = {1, 2, 3};
    char k5[] = "aaa";
    CHECK_EQ_INT(slowestKey(t5, 3, k5), 'a');

    int t6[] = {10, 20, 30, 40};
    char k6[] = "dcba";
    CHECK_EQ_INT(slowestKey(t6, 4, k6), 'd');

    puts("1629. Slowest Key: OK");
    return 0;
}
