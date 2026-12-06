#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int countTime(char *time);

int main(void)
{
    CHECK_EQ_INT(countTime("?5:00"), 2);
    CHECK_EQ_INT(countTime("0?:0?"), 100);
    CHECK_EQ_INT(countTime("??:??"), 1440);
    CHECK_EQ_INT(countTime("?2:16"), 3);
    CHECK_EQ_INT(countTime("2?:?0"), 24);
    CHECK_EQ_INT(countTime("?4:03"), 2);
    CHECK_EQ_INT(countTime("12:34"), 1);

    puts("2437. Number of Valid Clock Times: OK");
    return 0;
}
