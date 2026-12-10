#include "test_util.h"

int convertTime(char *current, char *correct);

int main(void)
{
    CHECK_EQ_INT(convertTime("02:20", "03:00"), 4);
    CHECK_EQ_INT(convertTime("11:00", "11:01"), 1);
    CHECK_EQ_INT(convertTime("00:00", "23:59"), 32);
    CHECK_EQ_INT(convertTime("01:00", "01:00"), 0);

    puts("2224. Minimum Number of Operations to Convert Time: OK");
    return 0;
}
