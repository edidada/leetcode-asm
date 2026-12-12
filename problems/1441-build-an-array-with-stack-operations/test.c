#include <stdbool.h>
#include "test_util.h"

char **buildArray(int *target, int targetSize, int n, int *returnSize);

int main(void)
{
    int a[] = {1, 3};
    int rs = 0;
    char **r = buildArray(a, 2, 3, &rs);
    CHECK_EQ_INT(rs, 4);
    CHECK_STR_EQ(r[0], "Push");
    CHECK_STR_EQ(r[1], "Push");
    CHECK_STR_EQ(r[2], "Pop");
    CHECK_STR_EQ(r[3], "Push");

    int b[] = {1, 2, 3};
    int rs2 = 0;
    char **r2 = buildArray(b, 3, 3, &rs2);
    (void)r2;
    CHECK_EQ_INT(rs2, 3);

    int c[] = {2, 3, 4};
    int rs3 = 0;
    char **r3 = buildArray(c, 3, 4, &rs3);
    CHECK_EQ_INT(rs3, 5);
    CHECK_STR_EQ(r3[0], "Push");
    CHECK_STR_EQ(r3[1], "Pop");
    CHECK_STR_EQ(r3[4], "Push");

    puts("1441. Build an Array With Stack Operations: OK");
    return 0;
}