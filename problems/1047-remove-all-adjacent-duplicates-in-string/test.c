#include "test_util.h"

char *removeDuplicates(char *s);

int main(void)
{
    char b1[] = "abbaca";
    CHECK_STR_EQ(removeDuplicates(b1), "ca");

    char b2[] = "azxxzy";
    CHECK_STR_EQ(removeDuplicates(b2), "ay");

    char b3[] = "a";
    CHECK_STR_EQ(removeDuplicates(b3), "a");

    char b4[] = "aa";
    CHECK_STR_EQ(removeDuplicates(b4), "");

    puts("1047. Remove All Adjacent Duplicates In String: OK");
    return 0;
}
