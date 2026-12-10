#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

bool canConvertString(char *s, char *t, int k);

int main(void)
{
    char s1[] = "input";
    char t1[] = "ouput";
    CHECK(canConvertString(s1, t1, 9));

    char s2[] = "input";
    char t2[] = "output";
    CHECK(!canConvertString(s2, t2, 9));

    char s3[] = "aab";
    char t3[] = "bbb";
    CHECK(canConvertString(s3, t3, 27));
    CHECK(!canConvertString(s3, t3, 26));

    char s4[] = "abc";
    char t4[] = "bcd";
    CHECK(canConvertString(s4, t4, 53));
    CHECK(!canConvertString(s4, t4, 52));

    char s5[] = "abc";
    char t5[] = "abc";
    CHECK(canConvertString(s5, t5, 0));

    puts("1540. Can Convert String in K Moves: OK");
    return 0;
}
