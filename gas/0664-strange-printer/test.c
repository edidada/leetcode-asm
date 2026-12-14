#include <stdio.h>
#include "leetcode.h"
#include "test_util.h"

int main(void)
{
    CHECK_EQ_INT(strangePrinter((char *)"aaabbb"), 2);
    CHECK_EQ_INT(strangePrinter((char *)"aba"), 2);
    CHECK_EQ_INT(strangePrinter((char *)"abc"), 3);
    CHECK_EQ_INT(strangePrinter((char *)"a"), 1);
    CHECK_EQ_INT(strangePrinter((char *)"aaaa"), 1);
    CHECK_EQ_INT(strangePrinter((char *)"abac"), 3);
    puts("664. Strange Printer: OK");
    return 0;
}
