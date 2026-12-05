#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

char repeatedCharacter(char *s);

int main(void)
{
    CHECK_EQ_INT(repeatedCharacter("abccbaacz"), 'c');
    CHECK_EQ_INT(repeatedCharacter("abcdd"), 'd');
    CHECK_EQ_INT(repeatedCharacter("aa"), 'a');
    CHECK_EQ_INT(repeatedCharacter("abcdefgg"), 'g');
    CHECK_EQ_INT(repeatedCharacter("abcabc"), 'a');
    CHECK_EQ_INT(repeatedCharacter("zz"), 'z');

    puts("2351. First Letter to Appear Twice: OK");
    return 0;
}
