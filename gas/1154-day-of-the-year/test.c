#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int dayOfYear(char *date);

int main(void)
{
    CHECK_EQ_INT(dayOfYear("2019-01-09"), 9);
    CHECK_EQ_INT(dayOfYear("2019-02-10"), 41);
    CHECK_EQ_INT(dayOfYear("2003-03-01"), 60);
    CHECK_EQ_INT(dayOfYear("2004-03-01"), 61);
    CHECK_EQ_INT(dayOfYear("2019-12-31"), 365);
    CHECK_EQ_INT(dayOfYear("2020-12-31"), 366);
    CHECK_EQ_INT(dayOfYear("1900-03-01"), 60);
    CHECK_EQ_INT(dayOfYear("2000-03-01"), 61);
    CHECK_EQ_INT(dayOfYear("2020-02-29"), 60);
    CHECK_EQ_INT(dayOfYear("1971-01-01"), 1);

    puts("1154. Day of the Year: OK");
    return 0;
}
