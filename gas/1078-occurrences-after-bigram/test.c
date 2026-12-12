#include <stdbool.h>
#include "test_util.h"

char **findOcurrences(char *text, char *first, char *second, int *returnSize);

int main(void)
{
    int rs = 0;
    char **r = findOcurrences("alice is a good girl she is a good student", "a", "good", &rs);
    CHECK_EQ_INT(rs, 2);
    CHECK_STR_EQ(r[0], "girl");
    CHECK_STR_EQ(r[1], "student");

    int rs2 = 0;
    char **r2 = findOcurrences("we will we will rock you", "we", "will", &rs2);
    CHECK_EQ_INT(rs2, 2);
    CHECK_STR_EQ(r2[0], "we");
    CHECK_STR_EQ(r2[1], "rock");

    int rs3 = 0;
    char **r3 = findOcurrences("a b", "a", "b", &rs3);
    CHECK_EQ_INT(rs3, 0);
    (void)r3;

    puts("1078. Occurrences After Bigram: OK");
    return 0;
}