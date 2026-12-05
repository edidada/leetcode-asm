#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

char *dayOfTheWeek(int day, int month, int year);

int main(void)
{
    CHECK_STR_EQ(dayOfTheWeek(1, 1, 1971), "Friday");
    CHECK_STR_EQ(dayOfTheWeek(1, 1, 2019), "Tuesday");
    CHECK_STR_EQ(dayOfTheWeek(10, 1, 2021), "Sunday");
    CHECK_STR_EQ(dayOfTheWeek(1, 1, 2001), "Monday");
    CHECK_STR_EQ(dayOfTheWeek(29, 2, 2020), "Saturday");
    CHECK_STR_EQ(dayOfTheWeek(31, 12, 2100), "Friday");
    CHECK_STR_EQ(dayOfTheWeek(18, 10, 2024), "Friday");
    CHECK_STR_EQ(dayOfTheWeek(6, 12, 2026), "Sunday");
    CHECK_STR_EQ(dayOfTheWeek(31, 12, 1999), "Friday");

    puts("1185. Day of the Week: OK");
    return 0;
}
