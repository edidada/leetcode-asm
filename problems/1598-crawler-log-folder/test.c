#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int minOperations(char **logs, int logsSize);

int main(void)
{
    char *l1[] = {"d1/", "d2/", "../", "d21/", "./"};
    CHECK_EQ_INT(minOperations(l1, 5), 2);

    char *l2[] = {"d1/", "d2/", "./", "d3/", "../", "d31/"};
    CHECK_EQ_INT(minOperations(l2, 6), 3);

    char *l3[] = {"d1/", "../", "../", "../"};
    CHECK_EQ_INT(minOperations(l3, 4), 0);

    char *l4[] = {"./", "../", "./"};
    CHECK_EQ_INT(minOperations(l4, 3), 0);

    char *l5[] = {"a/", "b/", "c/"};
    CHECK_EQ_INT(minOperations(l5, 3), 3);

    char *l6[] = {"a/", "b/", "../", "c/", "../", "../", "../"};
    CHECK_EQ_INT(minOperations(l6, 7), 0);

    CHECK_EQ_INT(minOperations(l4, 0), 0);

    puts("1598. Crawler Log Folder: OK");
    return 0;
}
