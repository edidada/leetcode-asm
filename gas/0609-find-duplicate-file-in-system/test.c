#include <stdio.h>
#include <string.h>
#include "leetcode.h"
#include "test_util.h"

static int has(char **arr, int n, const char *s) {
    for (int i = 0; i < n; i++) if (strcmp(arr[i], s) == 0) return 1;
    return 0;
}

int main(void) {
    char a0[] = "root/a 1.txt(abcd) 2.txt(efgh)";
    char a1[] = "root/c 3.txt(abcd)";
    char a2[] = "root/c/d 4.txt(efgh)";
    char a3[] = "root 5.txt(efgh)";
    char *p1[] = {a0, a1, a2, a3};
    int n1 = 0;
    char **r1 = findDuplicate(p1, 4, &n1);
    CHECK_EQ_INT(n1, 5);
    CHECK(has(r1, n1, "root/a/1.txt"));
    CHECK(has(r1, n1, "root/c/3.txt"));
    CHECK(has(r1, n1, "root/a/2.txt"));
    CHECK(has(r1, n1, "root/c/d/4.txt"));
    CHECK(has(r1, n1, "root/5.txt"));

    char b0[] = "root/a 1.txt(abcd) 2.txt(efsfgh)";
    char b1[] = "root/c 3.txt(abcd)";
    char *p2[] = {b0, b1};
    int n2 = 0;
    char **r2 = findDuplicate(p2, 2, &n2);
    CHECK_EQ_INT(n2, 2);
    CHECK(has(r2, n2, "root/a/1.txt"));
    CHECK(has(r2, n2, "root/c/3.txt"));

    puts("609. Find Duplicate File in System: OK");
    return 0;
}