#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

char *processStr(char *s);

int main(void)
{
    CHECK_STR_EQ(processStr("a#b%*"), "ba");
    CHECK_STR_EQ(processStr("z*#"), "");
    CHECK_STR_EQ(processStr("abc"), "abc");
    CHECK_STR_EQ(processStr("a#%"), "aa");
    CHECK_STR_EQ(processStr("#"), "");
    CHECK_STR_EQ(processStr("abc*%"), "ba");

    puts("3612. Process String with Special Operations I: OK");
    return 0;
}
