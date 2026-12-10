#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int daysBetweenDates(char *date1, char *date2);

int main(void)
{
    CHECK_EQ_INT(daysBetweenDates("2019-06-29", "2019-06-30"), 1);
    CHECK_EQ_INT(daysBetweenDates("2019-06-30", "2019-06-29"), 1);
    CHECK_EQ_INT(daysBetweenDates("2019-01-01", "2019-12-31"), 364);
    CHECK_EQ_INT(daysBetweenDates("2020-01-01", "2020-12-31"), 365);
    CHECK_EQ_INT(daysBetweenDates("2020-01-15", "2019-12-31"), 15);
    CHECK_EQ_INT(daysBetweenDates("2019-03-01", "2019-02-28"), 1);
    CHECK_EQ_INT(daysBetweenDates("2000-02-29", "2000-03-01"), 1);
    CHECK_EQ_INT(daysBetweenDates("2100-02-28", "2100-03-01"), 1);
    CHECK_EQ_INT(daysBetweenDates("1971-01-01", "2100-12-31"), 47481);

    puts("1360. Number of Days Between Two Dates: OK");
    return 0;
}
