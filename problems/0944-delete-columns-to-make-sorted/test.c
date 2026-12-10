#include "test_util.h"

int minDeletionSize(char **strs, int strsSize);

int main(void)
{
    char *a[] = {"cba", "daf", "ghi"};
    CHECK_EQ_INT(minDeletionSize(a, 3), 1);
    char *b[] = {"a", "b"};
    CHECK_EQ_INT(minDeletionSize(b, 2), 0);
    char *c[] = {"zyx", "wvu", "tsr"};
    CHECK_EQ_INT(minDeletionSize(c, 3), 3);
    puts("944. Delete Columns to Make Sorted: OK");
    return 0;
}