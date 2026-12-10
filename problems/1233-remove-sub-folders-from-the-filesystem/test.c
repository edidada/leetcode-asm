#include "test_util.h"

char ***removeSubfolders(char **folder, int folderSize, int *returnSize);

static int has(char **a, int n, const char *s)
{
    for (int i = 0; i < n; i++)
        if (strcmp(a[i], s) == 0)
            return 1;
    return 0;
}

int main(void)
{
    char *f1[] = {"/a", "/a/b", "/c/d", "/c/d/e", "/c/f"};
    int n1 = 0;
    char ***r1 = removeSubfolders(f1, 5, &n1);
    char **a1 = *r1;
    CHECK_EQ_INT(n1, 3);
    CHECK_EQ_INT(has(a1, n1, "/a"), 1);
    CHECK_EQ_INT(has(a1, n1, "/c/d"), 1);
    CHECK_EQ_INT(has(a1, n1, "/c/f"), 1);

    char *f2[] = {"/a", "/a/b/c", "/a/b/d"};
    int n2 = 0;
    char ***r2 = removeSubfolders(f2, 3, &n2);
    char **a2 = *r2;
    CHECK_EQ_INT(n2, 1);
    CHECK_STR_EQ(a2[0], "/a");

    char *f3[] = {"/a/b/c", "/a/b/ca", "/a/b/d"};
    int n3 = 0;
    char ***r3 = removeSubfolders(f3, 3, &n3);
    char **a3 = *r3;
    CHECK_EQ_INT(n3, 3);
    CHECK_STR_EQ(a3[0], "/a/b/c");
    CHECK_STR_EQ(a3[1], "/a/b/ca");
    CHECK_STR_EQ(a3[2], "/a/b/d");
    puts("1233. Remove Sub-Folders from the Filesystem: OK");
    return 0;
}