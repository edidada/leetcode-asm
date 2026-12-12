# 1106. Parsing A Boolean Expression（GAS 版）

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

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(嵌套深度)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。