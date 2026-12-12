#include <stdbool.h>
#include <string.h>
#include "test_util.h"

char **commonChars(char **words, int wordsSize, int *returnSize);

static int count_char(char **arr, int n, char c)
{
    int k = 0;
    for (int i = 0; i < n; i++)
        if (arr[i][0] == c)
            k++;
    return k;
}

int main(void)
{
    char *a[] = {"bella", "label", "roller"};
    int rs = 0;
    char **r = commonChars(a, 3, &rs);
    CHECK_EQ_INT(rs, 3);
    CHECK_EQ_INT(count_char(r, rs, 'e'), 1);
    CHECK_EQ_INT(count_char(r, rs, 'l'), 2);

    char *b[] = {"cool", "lock", "cook"};
    int rs2 = 0;
    char **r2 = commonChars(b, 3, &rs2);
    CHECK_EQ_INT(rs2, 2);
    CHECK_EQ_INT(count_char(r2, rs2, 'c'), 1);
    CHECK_EQ_INT(count_char(r2, rs2, 'o'), 1);

    puts("1002. Find Common Characters: OK");
    return 0;
}