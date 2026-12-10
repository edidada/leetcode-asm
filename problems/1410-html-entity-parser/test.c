#include "test_util.h"

char *entityParser(char *text);

int main(void)
{
    char a[] = "&amp; is an HTML entity but &ambassador; is not.";
    CHECK_STR_EQ(entityParser(a), "& is an HTML entity but &ambassador; is not.");

    char b[] = "and I quote: &quot;...&quot;";
    CHECK_STR_EQ(entityParser(b), "and I quote: \"...\"");

    char c[] = "Stay home! Practice on Leetcode :)";
    CHECK_STR_EQ(entityParser(c), "Stay home! Practice on Leetcode :)");

    char d[] = "x &gt; y &amp;&amp; x &lt; y is always false";
    CHECK_STR_EQ(entityParser(d), "x > y && x < y is always false");

    char e[] = "leetcode.com&frasl;problemset&frasl;all";
    CHECK_STR_EQ(entityParser(e), "leetcode.com/problemset/all");

    char f[] = "&apos;hi&apos;";
    CHECK_STR_EQ(entityParser(f), "'hi'");
    puts("1410. HTML Entity Parser: OK");
    return 0;
}
