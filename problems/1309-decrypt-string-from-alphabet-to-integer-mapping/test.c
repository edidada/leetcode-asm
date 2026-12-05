#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

char *freqAlphabets(char *s);

int main(void)
{
    CHECK_STR_EQ(freqAlphabets("10#11#12"), "jkab");
    CHECK_STR_EQ(freqAlphabets("1326#"), "acz");
    CHECK_STR_EQ(freqAlphabets("25#"), "y");
    CHECK_STR_EQ(freqAlphabets("1"), "a");
    CHECK_STR_EQ(freqAlphabets("26#"), "z");
    CHECK_STR_EQ(freqAlphabets("10#"), "j");
    CHECK_STR_EQ(freqAlphabets("123456789"), "abcdefghi");
    CHECK_STR_EQ(freqAlphabets("11#12#13#14#15#16#17#18#19#20#21#22#23#24#25#26#"),
                 "klmnopqrstuvwxyz");

    puts("1309. Decrypt String from Alphabet to Integer Mapping: OK");
    return 0;
}
