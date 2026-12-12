#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

char processStr(char *s, long long k);

static void check_char(char got, char want)
{
    CHECK(got == want);
}

int main(void)
{
    check_char(processStr("a#b%*", 1), 'a');
    check_char(processStr("cd%#*#", 3), 'd');
    check_char(processStr("z*#", 0), '.');
    check_char(processStr("abc", 2), 'c');
    check_char(processStr("abc", 3), '.');
    check_char(processStr("ab%", 0), 'b');
    check_char(processStr("ab%", 1), 'a');
    check_char(processStr("a", 0), 'a');

    puts("3614. Process String with Special Operations II: OK");
    return 0;
}
