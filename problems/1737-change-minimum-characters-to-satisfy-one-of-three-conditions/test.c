#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int minCharacters(char *a, char *b);

int main(void)
{
    CHECK_EQ_INT(minCharacters("aba", "caa"), 2);
    CHECK_EQ_INT(minCharacters("dabadd", "cda"), 3);
    CHECK_EQ_INT(minCharacters("a", "b"), 0);
    CHECK_EQ_INT(minCharacters("a", "a"), 0);
    CHECK_EQ_INT(minCharacters("abc", "abc"), 3);
    CHECK_EQ_INT(minCharacters("zzz", "aaa"), 0);

    puts("1737. Change Minimum Characters to Satisfy One of Three Conditions: OK");
    return 0;
}
