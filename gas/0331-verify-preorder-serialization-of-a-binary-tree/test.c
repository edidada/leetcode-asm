#include <stdbool.h>
#include "test_util.h"

bool isValidSerialization(char *preorder);

int main(void)
{
    CHECK(isValidSerialization("9,3,4,#,#,1,#,#,2,#,6,#,#"));
    CHECK(!isValidSerialization("1,#"));
    CHECK(!isValidSerialization("9,#,#,1"));
    CHECK(isValidSerialization("#"));
    CHECK(isValidSerialization("1,#,#"));
    CHECK(!isValidSerialization("1,#,#,#,#"));

    puts("331. Verify Preorder Serialization of a Binary Tree: OK");
    return 0;
}