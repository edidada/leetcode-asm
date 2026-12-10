#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

char *maximumTime(char *time);

int main(void)
{
    char t1[] = "2?:?0";
    CHECK_STR_EQ(maximumTime(t1), "23:50");

    char t2[] = "0?:3?";
    CHECK_STR_EQ(maximumTime(t2), "09:39");

    char t3[] = "1?:22";
    CHECK_STR_EQ(maximumTime(t3), "19:22");

    char t4[] = "?4:03";
    CHECK_STR_EQ(maximumTime(t4), "14:03");

    char t5[] = "??:??";
    CHECK_STR_EQ(maximumTime(t5), "23:59");

    char t6[] = "12:34";
    CHECK_STR_EQ(maximumTime(t6), "12:34");

    puts("1736. Latest Time by Replacing Hidden Digits: OK");
    return 0;
}
