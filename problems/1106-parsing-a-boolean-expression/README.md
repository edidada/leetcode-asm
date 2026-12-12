# 1106. Parsing A Boolean Expression

[LeetCode](https://leetcode.com/problems/parsing-a-boolean-expression/)

## 思路

文法很规整，直接递归下降：

```
expr := 't' | 'f' | '!' '(' expr ')' | ('&'|'|') '(' expr (',' expr)* ')'
```

用一个全局游标记录当前扫描位置：

- `t` / `f` 直接返回 1 / 0；
- `!`：解析一个子表达式后取反；
- `&` / `|`：反复解析子表达式，遇到 `,` 继续、遇到 `)` 结束，分别做与 / 或累计。

## 复杂度

- 时间：O(n)
- 空间：O(嵌套深度)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。