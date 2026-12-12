#include <stdbool.h>
#include "test_util.h"

bool isNumber(char *s);

static void check_case(const char *s, int expect)
{
    char *x = (char *)malloc(strlen(s) + 1);
    strcpy(x, s);
    CHECK_EQ_INT(isNumber(x) ? 1 : 0, expect);
    free(x);
}

int main(void)
{
    check_case("0", 1);
    check_case("e", 0);
    check_case(".", 0);
    check_case(".1", 1);
    check_case("2e10", 1);
    check_case("-90E3", 1);
    check_case("1e", 0);
    check_case("e3", 0);
    check_case("6e-1", 1);
    check_case("99e2.5", 0);
    check_case("53.5e93", 1);
    check_case("--6", 0);
    check_case("-+3", 0);
    check_case("95a54e53", 0);
    check_case(" ", 0);
    check_case(" 1 ", 1);
    check_case("+.8", 1);
    check_case("46.e3", 1);
    check_case("-.", 0);
    check_case("1.", 1);

    puts("65. Valid Number: OK");
    return 0;
}
