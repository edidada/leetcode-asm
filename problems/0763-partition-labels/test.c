#include <stdbool.h>
#include "test_util.h"

int *partitionLabels(char *s, int *returnSize);

int main(void)
{
    int rs = 0;
    int *a = partitionLabels("ababcbacadefegdehijhklij", &rs);
    CHECK_EQ_INT(rs, 3);
    CHECK_EQ_INT(a[0], 9);
    CHECK_EQ_INT(a[1], 7);
    CHECK_EQ_INT(a[2], 8);

    rs = 0;
    int *b = partitionLabels("eccbbbbdec", &rs);
    CHECK_EQ_INT(rs, 1);
    CHECK_EQ_INT(b[0], 10);

    rs = 0;
    int *c = partitionLabels("a", &rs);
    CHECK_EQ_INT(rs, 1);
    CHECK_EQ_INT(c[0], 1);

    puts("763. Partition Labels: OK");
    return 0;
}