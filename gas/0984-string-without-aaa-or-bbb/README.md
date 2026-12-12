# 984. String Without AAA or BBB（GAS 版）

[LeetCode](https://leetcode.com/problems/string-without-aaa-or-bbb/)

## 思路

贪心构造：每次优先放当前剩余更多的字符，但如果最近两个字符都与它相同（会形成 `aaa` 或 `bbb`），就改放另一个字符。这样能保证在可行的输入上一定构造成功。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(a+b)
- 空间：O(a+b)（输出串）

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。