#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

char *interpret(char *command);

int main(void)
{
    char c1[] = "G()(al)";
    CHECK_STR_EQ(interpret(c1), "Goal");

    char c2[] = "G()()()()(al)";
    CHECK_STR_EQ(interpret(c2), "Gooooal");

    char c3[] = "(al)G(al)()()G";
    CHECK_STR_EQ(interpret(c3), "alGalooG");

    char c4[] = "G";
    CHECK_STR_EQ(interpret(c4), "G");

    char c5[] = "()";
    CHECK_STR_EQ(interpret(c5), "o");

    char c6[] = "(al)";
    CHECK_STR_EQ(interpret(c6), "al");

    char c7[] = "GGGG";
    CHECK_STR_EQ(interpret(c7), "GGGG");

    puts("1678. Goal Parser Interpretation: OK");
    return 0;
}
