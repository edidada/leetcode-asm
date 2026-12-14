#include <stdio.h>
#include "leetcode.h"
#include "test_util.h"

int main(void)
{
    char *a1[] = {"babca", "bbazb"};
    char *a2[] = {"edcba"};
    char *a3[] = {"ghi", "def", "abc"};
    char *a4[] = {"a", "a"};
    CHECK_EQ_INT(minDeletionSize(a1, 2), 3);
    CHECK_EQ_INT(minDeletionSize(a2, 1), 4);
    CHECK_EQ_INT(minDeletionSize(a3, 3), 0);
    CHECK_EQ_INT(minDeletionSize(a4, 2), 0);
    puts("960. Delete Columns to Make Sorted III: OK");
    return 0;
}
