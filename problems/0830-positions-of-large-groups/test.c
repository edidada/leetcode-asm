#include <stdbool.h>
#include "test_util.h"

int **largeGroupPositions(char *s, int *returnSize, int **returnColumnSizes);

int main(void)
{
    char a[] = "abbxxxxzzy";
    int rs = 0, *cols = 0;
    int **r = largeGroupPositions(a, &rs, &cols);
    CHECK_EQ_INT(rs, 1);
    CHECK_EQ_INT(r[0][0], 3);
    CHECK_EQ_INT(r[0][1], 6);

    char b[] = "abc";
    int rs2 = 0, *cols2 = 0;
    int **r2 = largeGroupPositions(b, &rs2, &cols2);
    CHECK_EQ_INT(rs2, 0);
    (void)r2;

    char c[] = "abcdddeeeeaabbbcd";
    int rs3 = 0, *cols3 = 0;
    int **r3 = largeGroupPositions(c, &rs3, &cols3);
    CHECK_EQ_INT(rs3, 3);
    CHECK_EQ_INT(r3[0][0], 3);
    CHECK_EQ_INT(r3[0][1], 5);
    CHECK_EQ_INT(r3[1][0], 6);
    CHECK_EQ_INT(r3[1][1], 9);
    CHECK_EQ_INT(r3[2][0], 12);
    CHECK_EQ_INT(r3[2][1], 14);

    puts("830. Positions of Large Groups: OK");
    return 0;
}