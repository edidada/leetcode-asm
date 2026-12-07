#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

long long distinctNames(char **ideas, int ideasSize);

int main(void)
{
    char *a1[] = {(char *)"coffee", (char *)"donuts", (char *)"time",
                  (char *)"toffee"};
    CHECK_EQ_INT(distinctNames(a1, 4), 6);

    char *a2[] = {(char *)"lack", (char *)"back"};
    CHECK_EQ_INT(distinctNames(a2, 2), 0);

    char *a3[] = {(char *)"ab", (char *)"ba"};
    CHECK_EQ_INT(distinctNames(a3, 2), 2);

    char *a4[] = {(char *)"aa", (char *)"bb", (char *)"cc"};
    CHECK_EQ_INT(distinctNames(a4, 3), 6);

    char *a5[] = {(char *)"a", (char *)"b", (char *)"c"};
    CHECK_EQ_INT(distinctNames(a5, 3), 0);

    puts("2306. Naming a Company: OK");
    return 0;
}
