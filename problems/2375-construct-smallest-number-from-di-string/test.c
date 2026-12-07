#include <stdbool.h>
#include <stdint.h>

#include "test_util.h"

char *smallestNumber(char *pattern);

int main(void)
{
    char p1[] = "IIIDIDDD";
    CHECK_STR_EQ(smallestNumber(p1), "123549876");

    char p2[] = "DDD";
    CHECK_STR_EQ(smallestNumber(p2), "4321");

    char p3[] = "I";
    CHECK_STR_EQ(smallestNumber(p3), "12");

    char p4[] = "D";
    CHECK_STR_EQ(smallestNumber(p4), "21");

    char p5[] = "IIII";
    CHECK_STR_EQ(smallestNumber(p5), "12345");

    char p6[] = "DDDD";
    CHECK_STR_EQ(smallestNumber(p6), "54321");

    puts("2375. Construct Smallest Number From DI String: OK");
    return 0;
}
