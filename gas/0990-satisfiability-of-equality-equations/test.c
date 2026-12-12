#include "test_util.h"
#include <stdbool.h>

bool equationsPossible(char **equations, int equationsSize);

int main(void)
{
    char *a[2] = {"a==b", "b!=a"};
    CHECK(equationsPossible(a, 2) == false);
    char *b[2] = {"b==a", "a==b"};
    CHECK(equationsPossible(b, 2) == true);
    char *c[3] = {"a==b", "b==c", "a==c"};
    CHECK(equationsPossible(c, 3) == true);
    char *d[3] = {"a==b", "b!=c", "c==a"};
    CHECK(equationsPossible(d, 3) == false);
    char *e[3] = {"c==c", "b==d", "x!=z"};
    CHECK(equationsPossible(e, 3) == true);
    char *f[1] = {"a!=a"};
    CHECK(equationsPossible(f, 1) == false);
    puts("990. Satisfiability of Equality Equations: OK");
    return 0;
}