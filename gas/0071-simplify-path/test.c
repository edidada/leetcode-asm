#include "test_util.h"

char *simplifyPath(char *path);

static void check_case(const char *path, const char *expect)
{
    size_t n = strlen(path);
    char *in = (char *)malloc(n + 1);
    memcpy(in, path, n + 1);

    char *got = simplifyPath(in);
    CHECK_STR_EQ(in, path);
    CHECK_STR_EQ(got, expect);
    free(got);
    free(in);
}

int main(void)
{
    check_case("/home/", "/home");
    check_case("/../", "/");
    check_case("/home//foo/", "/home/foo");
    check_case("/a/./b/../../c/", "/c");
    check_case("/a/../../b/../c//.//", "/c");
    check_case("/...", "/...");
    check_case("", "/");
    check_case("/", "/");
    check_case("/a//b////c/d//././/..", "/a/b/c");
    check_case("/abc/def/ghi/", "/abc/def/ghi");
    check_case("/..hidden", "/..hidden");

    puts("71. Simplify Path: OK");
    return 0;
}
