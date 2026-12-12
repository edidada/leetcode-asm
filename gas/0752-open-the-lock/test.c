#include <stdbool.h>
#include "test_util.h"

int openLock(char **deadends, int deadendsSize, char *target);

int main(void)
{
    char *d1[] = {"0201", "0101", "0102", "1212", "2002"};
    CHECK_EQ_INT(openLock(d1, 5, "0202"), 6);

    char *d2[] = {"8888"};
    CHECK_EQ_INT(openLock(d2, 1, "0009"), 1);

    char *d3[] = {"8887", "8889", "8878", "8898", "8788", "8988", "7888", "9888"};
    CHECK_EQ_INT(openLock(d3, 8, "8888"), -1);

    char *d4[] = {"0000"};
    CHECK_EQ_INT(openLock(d4, 1, "8888"), -1);

    puts("752. Open the Lock: OK");
    return 0;
}