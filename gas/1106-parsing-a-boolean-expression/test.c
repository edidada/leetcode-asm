#include <stdbool.h>
#include "test_util.h"

bool parseBoolExpr(char *e);

int main(void)
{
    CHECK(parseBoolExpr("&(|(f))") == false);
    CHECK(parseBoolExpr("|(f,f,f,t)") == true);
    CHECK(parseBoolExpr("!(&(f,t))") == true);
    CHECK(parseBoolExpr("t") == true);
    CHECK(parseBoolExpr("f") == false);
    CHECK(parseBoolExpr("!(f)") == true);
    CHECK(parseBoolExpr("&(t,t)") == true);
    CHECK(parseBoolExpr("|(&(t,f,t),!(t))") == false);
    puts("1106. Parsing A Boolean Expression: OK");
    return 0;
}