#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int countDaysTogether(char *arriveAlice, char *leaveAlice,
                      char *arriveBob, char *leaveBob);

int main(void)
{
    CHECK_EQ_INT(countDaysTogether("08-15", "08-18", "08-16", "08-19"), 3);
    CHECK_EQ_INT(countDaysTogether("10-01", "10-31", "11-01", "12-31"), 0);
    CHECK_EQ_INT(countDaysTogether("01-01", "12-31", "01-01", "12-31"), 365);
    CHECK_EQ_INT(countDaysTogether("08-15", "08-15", "08-15", "08-15"), 1);
    CHECK_EQ_INT(countDaysTogether("01-01", "01-31", "02-01", "02-28"), 0);
    CHECK_EQ_INT(countDaysTogether("02-28", "03-01", "02-27", "02-28"), 1);

    puts("2409. Count Days Spent Together: OK");
    return 0;
}
