#include "leetcode.h"
#include "test_util.h"

int main(void)
{
    int widths[26];
    for (int i = 0; i < 26; ++i) {
        widths[i] = 10;
    }

    int rs = -1;
    char a[] = "abcdefghijklmnopqrstuvwxyz";
    int *r = numberOfLines(widths, 26, a, &rs);
    CHECK_EQ_INT(rs, 2);
    CHECK_EQ_INT(r[0], 3);
    CHECK_EQ_INT(r[1], 60);

    char b[] = "bbbcccdddaaa";
    int w2[26] = {4, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10,
                  10, 10, 10, 10, 10, 10, 10, 10, 10, 10};
    r = numberOfLines(w2, 26, b, &rs);
    CHECK_EQ_INT(rs, 2);
    CHECK_EQ_INT(r[0], 2);
    CHECK_EQ_INT(r[1], 4);

    char c[] = "";
    r = numberOfLines(widths, 26, c, &rs);
    CHECK_EQ_INT(r[0], 1);
    CHECK_EQ_INT(r[1], 0);

    puts("806. Number of Lines To Write String: OK");
    return 0;
}
