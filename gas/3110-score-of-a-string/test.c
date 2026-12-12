#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int scoreOfString(char *s);

int main(void)
{
    CHECK_EQ_INT(scoreOfString("hello"), 13);
    CHECK_EQ_INT(scoreOfString("zaz"), 50);
    CHECK_EQ_INT(scoreOfString("a"), 0);
    CHECK_EQ_INT(scoreOfString("ab"), 1);

    puts("3110. Score of a String: OK");
    return 0;
}
