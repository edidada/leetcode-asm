#include <stdio.h>
#include <string.h>
#include "leetcode.h"
#include "test_util.h"

static int has(char **r, int n, const char *s) {
    for (int i = 0; i < n; i++) if (!strcmp(r[i], s)) return 1;
    return 0;
}

int main(void) {
    int rs = 0;
    char **r1 = ambiguousCoordinates("(123)", &rs);
    CHECK_EQ_INT(rs, 4);
    CHECK(has(r1, rs, "(1, 23)"));
    CHECK(has(r1, rs, "(1, 2.3)"));
    CHECK(has(r1, rs, "(12, 3)"));
    CHECK(has(r1, rs, "(1.2, 3)"));

    char **r2 = ambiguousCoordinates("(0123)", &rs);
    CHECK_EQ_INT(rs, 6);
    CHECK(has(r2, rs, "(0, 123)"));
    CHECK(has(r2, rs, "(0, 1.23)"));
    CHECK(has(r2, rs, "(0, 12.3)"));
    CHECK(has(r2, rs, "(0.1, 23)"));
    CHECK(has(r2, rs, "(0.1, 2.3)"));
    CHECK(has(r2, rs, "(0.12, 3)"));

    char **r3 = ambiguousCoordinates("(100)", &rs);
    CHECK_EQ_INT(rs, 1);
    CHECK(has(r3, rs, "(100, 0)"));
    puts("816. Ambiguous Coordinates: OK");
    return 0;
}