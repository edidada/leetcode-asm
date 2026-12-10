#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

char *reformatDate(char *date);

int main(void)
{
    CHECK_STR_EQ(reformatDate("20th Oct 2052"), "2052-10-20");
    CHECK_STR_EQ(reformatDate("6th Jun 1933"), "1933-06-06");
    CHECK_STR_EQ(reformatDate("26th May 1960"), "1960-05-26");
    CHECK_STR_EQ(reformatDate("1st Jan 2000"), "2000-01-01");
    CHECK_STR_EQ(reformatDate("31st Dec 2100"), "2100-12-31");
    CHECK_STR_EQ(reformatDate("2nd Feb 2020"), "2020-02-02");
    CHECK_STR_EQ(reformatDate("3rd Mar 2021"), "2021-03-03");
    CHECK_STR_EQ(reformatDate("11th Nov 1999"), "1999-11-11");
    CHECK_STR_EQ(reformatDate("30th Sep 1971"), "1971-09-30");
    CHECK_STR_EQ(reformatDate("12th Aug 2050"), "2050-08-12");

    puts("1507. Reformat Date: OK");
    return 0;
}
