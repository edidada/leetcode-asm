#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

char *compressedString(char *word);

int main(void)
{
    CHECK_STR_EQ(compressedString("abcde"), "1a1b1c1d1e");
    CHECK_STR_EQ(compressedString("aaaaaaaaaa"), "9a1a");
    CHECK_STR_EQ(compressedString("aaaaaaaaaaaaa"), "9a4a");
    CHECK_STR_EQ(compressedString("aabbbcc"), "2a3b2c");
    CHECK_STR_EQ(compressedString("z"), "1z");

    puts("3163. String Compression III: OK");
    return 0;
}
