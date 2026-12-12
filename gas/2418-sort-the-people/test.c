#include <stdbool.h>
#include "test_util.h"

char **sortPeople(char **names, int namesSize, int *heights, int heightsSize, int *returnSize);

int main(void)
{
    char *n1[] = {"Mary", "John", "Emma"};
    int h1[] = {180, 165, 170};
    int rs = 0;
    char **r = sortPeople(n1, 3, h1, 3, &rs);
    CHECK_EQ_INT(rs, 3);
    CHECK_STR_EQ(r[0], "Mary");
    CHECK_STR_EQ(r[1], "Emma");
    CHECK_STR_EQ(r[2], "John");

    char *n2[] = {"Alice", "Bob", "Bob"};
    int h2[] = {155, 185, 150};
    int rs2 = 0;
    char **r2 = sortPeople(n2, 3, h2, 3, &rs2);
    CHECK_STR_EQ(r2[0], "Bob");
    CHECK_STR_EQ(r2[1], "Alice");
    CHECK_STR_EQ(r2[2], "Bob");

    puts("2418. Sort the People: OK");
    return 0;
}