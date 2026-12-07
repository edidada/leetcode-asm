#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

char *robotWithString(char *s);

int main(void)
{
    CHECK_STR_EQ(robotWithString((char *)"zza"), "azz");
    CHECK_STR_EQ(robotWithString((char *)"bac"), "abc");
    CHECK_STR_EQ(robotWithString((char *)"bdda"), "addb");
    CHECK_STR_EQ(robotWithString((char *)"cba"), "abc");
    CHECK_STR_EQ(robotWithString((char *)"a"), "a");

    puts("2434. Using a Robot to Print the Lexicographically Smallest String: OK");
    return 0;
}
