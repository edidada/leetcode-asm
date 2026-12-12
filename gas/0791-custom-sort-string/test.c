#include "test_util.h"

char *customSortString(char *order, char *s);

int main(void)
{
    CHECK_STR_EQ(customSortString("cba", "abcd"), "cbad");
    CHECK_STR_EQ(customSortString("bcafg", "abcd"), "bcad");
    CHECK_STR_EQ(customSortString("xyz", "abc"), "abc");
    puts("791. Custom Sort String: OK");
    return 0;
}