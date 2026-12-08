#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int numberOfSubstrings(char *s);

int main(void)
{
    char a[] = "00011";
    CHECK_EQ_INT(numberOfSubstrings(a), 5);

    char b[] = "101";
    CHECK_EQ_INT(numberOfSubstrings(b), 5);

    char c[] = "111";
    CHECK_EQ_INT(numberOfSubstrings(c), 6);

    char d[] = "1";
    CHECK_EQ_INT(numberOfSubstrings(d), 1);

    char e[] = "0";
    CHECK_EQ_INT(numberOfSubstrings(e), 0);

    char f[] = "101101";
    CHECK_EQ_INT(numberOfSubstrings(f), 16);

    puts("3234. Count the Number of Substrings With Dominant Ones: OK");
    return 0;
}
