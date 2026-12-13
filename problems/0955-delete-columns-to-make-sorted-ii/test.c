#include <stdio.h>
#include "leetcode.h"
#include "test_util.h"

int main(void) {
    char *a[] = {"ca","bb","ac"};
    char *b[] = {"xc","yb","za"};
    char *c[] = {"zyx","wvu","tsr"};
    char *d[] = {"a"};
    CHECK_EQ_INT(minDeletionSize(a, 3), 1);
    CHECK_EQ_INT(minDeletionSize(b, 3), 0);
    CHECK_EQ_INT(minDeletionSize(c, 3), 3);
    CHECK_EQ_INT(minDeletionSize(d, 1), 0);
    puts("955. Delete Columns to Make Sorted II: OK");
    return 0;
}