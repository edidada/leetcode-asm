#include <stdio.h>
#include <string.h>
#include "leetcode.h"
#include "test_util.h"

static int has(char **r, int n, const char *s) {
    for (int i = 0; i < n; i++) if (!strcmp(r[i], s)) return 1;
    return 0;
}

int main(void) {
    char *c1[] = {"9001 discuss.leetcode.com"};
    int rs = 0;
    char **r1 = subdomainVisits(c1, 1, &rs);
    CHECK_EQ_INT(rs, 3);
    CHECK(has(r1, rs, "9001 discuss.leetcode.com"));
    CHECK(has(r1, rs, "9001 leetcode.com"));
    CHECK(has(r1, rs, "9001 com"));

    char *c2[] = {"900 google.mail.com", "50 yahoo.com", "1 intel.mail.com",
                  "5 wiki.org"};
    char **r2 = subdomainVisits(c2, 4, &rs);
    CHECK_EQ_INT(rs, 7);
    CHECK(has(r2, rs, "901 mail.com"));
    CHECK(has(r2, rs, "50 yahoo.com"));
    CHECK(has(r2, rs, "900 google.mail.com"));
    CHECK(has(r2, rs, "5 wiki.org"));
    CHECK(has(r2, rs, "5 org"));
    CHECK(has(r2, rs, "1 intel.mail.com"));
    CHECK(has(r2, rs, "951 com"));
    puts("811. Subdomain Visit Count: OK");
    return 0;
}