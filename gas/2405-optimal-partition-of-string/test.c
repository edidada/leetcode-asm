#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int partitionString(char *s);

int main(void)
{
    CHECK_EQ_INT(partitionString((char *)"abacaba"), 4);
    CHECK_EQ_INT(partitionString((char *)"ssssss"), 6);
    CHECK_EQ_INT(partitionString((char *)"abc"), 1);
    CHECK_EQ_INT(partitionString((char *)"aab"), 2);
    CHECK_EQ_INT(partitionString((char *)"abcdefghijklmnopqrstuvwxyz"), 1);

    puts("2405. Optimal Partition of String: OK");
    return 0;
}
