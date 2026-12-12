#include "test_util.h"

char **getFolderNames(char **names, int namesSize, int *returnSize);

static void check(char **names, int n, const char **exp)
{
    int sz = 0;
    char **r = getFolderNames(names, n, &sz);
    CHECK_EQ_INT(sz, n);
    for (int i = 0; i < n; i++)
        CHECK_STR_EQ(r[i], exp[i]);
}

int main(void)
{
    char *a[] = {"pes", "fifa", "gta", "pes(2019)"};
    const char *ea[] = {"pes", "fifa", "gta", "pes(2019)"};
    check(a, 4, ea);

    char *b[] = {"gta", "gta(1)", "gta", "avalon"};
    const char *eb[] = {"gta", "gta(1)", "gta(2)", "avalon"};
    check(b, 4, eb);

    char *c[] = {"onepiece", "onepiece(1)", "onepiece(2)", "onepiece(3)", "onepiece"};
    const char *ec[] = {"onepiece", "onepiece(1)", "onepiece(2)", "onepiece(3)", "onepiece(4)"};
    check(c, 5, ec);

    char *d[] = {"wano", "wano", "wano", "wano"};
    const char *ed[] = {"wano", "wano(1)", "wano(2)", "wano(3)"};
    check(d, 4, ed);

    char *e[] = {"kaido", "kaido(1)", "kaido", "kaido(1)"};
    const char *ee[] = {"kaido", "kaido(1)", "kaido(2)", "kaido(1)(1)"};
    check(e, 4, ee);

    puts("1487. Making File Names Unique: OK");
    return 0;
}
