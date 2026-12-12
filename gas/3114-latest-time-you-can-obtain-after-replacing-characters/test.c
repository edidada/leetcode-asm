#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

char *findLatestTime(char *s);

int main(void)
{
    char t1[] = "1?:?4";
    CHECK_STR_EQ(findLatestTime(t1), "19:54");

    char t2[] = "0?:5?";
    CHECK_STR_EQ(findLatestTime(t2), "09:59");

    char t3[] = "??:??";
    CHECK_STR_EQ(findLatestTime(t3), "23:59");

    char t4[] = "1?:??";
    CHECK_STR_EQ(findLatestTime(t4), "19:59");

    char t5[] = "2?:??";
    CHECK_STR_EQ(findLatestTime(t5), "23:59");

    char t6[] = "?9:??";
    CHECK_STR_EQ(findLatestTime(t6), "19:59");

    puts("3114. Latest Time You Can Obtain After Replacing Characters: OK");
    return 0;
}
