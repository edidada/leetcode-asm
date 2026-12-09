#include <stdbool.h>
#include "test_util.h"

int mirrorFrequency(char *s);

int main(void)
{
    char a[] = "ab1z9";
    CHECK_EQ_INT(mirrorFrequency(a), 3);
    char b[] = "4m7n";
    CHECK_EQ_INT(mirrorFrequency(b), 2);
    char c[] = "byby";
    CHECK_EQ_INT(mirrorFrequency(c), 0);
    char d[] = "a";
    CHECK_EQ_INT(mirrorFrequency(d), 1);
    char e[] = "09";
    CHECK_EQ_INT(mirrorFrequency(e), 0);

    puts("3889. Mirror Frequency Distance: OK");
    return 0;
}