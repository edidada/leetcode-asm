#include <stdio.h>
#include <string.h>
#include "leetcode.h"
#include "test_util.h"


int main(void)
{
    char *a0[] = {"John", "johnsmith@mail.com", "john_newyork@mail.com"};
    char *a1[] = {"John", "johnsmith@mail.com", "john00@mail.com"};
    char *a2[] = {"Mary", "mary@mail.com"};
    char *a3[] = {"John", "johnnybravo@mail.com"};
    char **acc[] = {a0, a1, a2, a3};
    int cols[] = {3, 3, 2, 2};

    int rs = 0;
    int *rcs = NULL;
    char ***res = accountsMerge(acc, 4, cols, &rs, &rcs);
    CHECK_EQ_INT(rs, 3);
    CHECK(rcs != NULL);

    int john_big = 0, mary = 0, john_small = 0, total_emails = 0;
    for (int i = 0; i < rs; i++) {
        int cnt = rcs[i];
        CHECK(cnt >= 2);
        for (int j = 2; j < cnt; j++)
            CHECK(strcmp(res[i][j - 1], res[i][j]) < 0);
        total_emails += cnt - 1;
        if (strcmp(res[i][0], "Mary") == 0) {
            mary++;
            CHECK_EQ_INT(cnt, 2);
        } else if (cnt == 4) {
            john_big++;
            CHECK_EQ_INT(strcmp(res[i][1], "john00@mail.com"), 0);
            CHECK_EQ_INT(strcmp(res[i][2], "john_newyork@mail.com"), 0);
            CHECK_EQ_INT(strcmp(res[i][3], "johnsmith@mail.com"), 0);
        } else if (cnt == 2 && strcmp(res[i][1], "johnnybravo@mail.com") == 0) {
            john_small++;
        } else {
            CHECK(0);
        }
    }
    CHECK_EQ_INT(john_big, 1);
    CHECK_EQ_INT(mary, 1);
    CHECK_EQ_INT(john_small, 1);
    CHECK_EQ_INT(total_emails, 5);

    puts("721. Accounts Merge: OK");
    return 0;
}
