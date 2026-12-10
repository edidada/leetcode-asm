#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

char *reorderSpaces(char *text);

int main(void)
{
    CHECK_STR_EQ(reorderSpaces("  this   is  a  sentence"),
                 "this   is   a   sentence");
    CHECK_STR_EQ(reorderSpaces(" practice   makes   perfect"),
                 "practice   makes   perfect ");
    CHECK_STR_EQ(reorderSpaces("hello world"), "hello world");
    CHECK_STR_EQ(reorderSpaces("a"), "a");
    CHECK_STR_EQ(reorderSpaces(" a"), "a ");
    CHECK_STR_EQ(reorderSpaces("  "), "");
    CHECK_STR_EQ(reorderSpaces("a  b"), "a  b");
    CHECK_STR_EQ(reorderSpaces("  a  b  "), "a      b");
    CHECK_STR_EQ(reorderSpaces("abc  def  ghi"), "abc  def  ghi");
    CHECK_STR_EQ(reorderSpaces("  hello  "), "hello    ");
    CHECK_STR_EQ(reorderSpaces(""), "");

    puts("1592. Rearrange Spaces Between Words: OK");
    return 0;
}
