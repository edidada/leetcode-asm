#include <stdbool.h>
#include "test_util.h"

int minRotations(char *s);

int main(void)
{
    char a[] = "0192837465";
    CHECK_EQ_INT(minRotations(a), 25);
    char b[] = "0000";
    CHECK_EQ_INT(minRotations(b), 0);
    char c[] = "9999";
    CHECK_EQ_INT(minRotations(c), 1);
    char d[] = "50";
    CHECK_EQ_INT(minRotations(d), 10);

    puts("4070. Minimum Rotations to Dial a Number I: OK");
    return 0;
}