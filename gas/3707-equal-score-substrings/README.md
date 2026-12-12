# 3707. Equal Score Substrings（GAS 版）

[LeetCode](https://leetcode.com/problems/equal-score-substrings/)

## 思路

先求整串分数 `total`，再从左往右累加前缀分数 `pre`，只要出现 `pre * 2 == total` 且右侧还有字符，就说明存在合法切分。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
