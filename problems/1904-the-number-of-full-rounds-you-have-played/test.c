#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int numberOfRounds(char *loginTime, char *logoutTime);

int main(void)
{
    CHECK_EQ_INT(numberOfRounds("09:31", "10:14"), 1);
    CHECK_EQ_INT(numberOfRounds("21:30", "03:00"), 22);
    CHECK_EQ_INT(numberOfRounds("00:00", "23:59"), 95);
    CHECK_EQ_INT(numberOfRounds("00:47", "00:57"), 0);
    CHECK_EQ_INT(numberOfRounds("00:00", "00:00"), 0);
    CHECK_EQ_INT(numberOfRounds("12:01", "12:46"), 2);

    puts("1904. The Number of Full Rounds You Have Played: OK");
    return 0;
}
