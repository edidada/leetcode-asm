# 1318. Minimum Flips to Make a OR b Equal to c（GAS 版）

[LeetCode](https://leetcode.com/problems/minimum-flips-to-make-a-or-b-equal-to-c/)

## 思路

按位独立处理，`c` 的每一位决定需要的翻转次数：

- `c` 该位为 0：`a`、`b` 该位的每个 1 都必须翻成 0，贡献 `(a&1) + (b&1)`；
- `c` 该位为 1：只要 `a|b` 该位为 1 即可，两者都为 0 时贡献 1。

循环 32 位累加即可。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(1)（固定 32 轮）
- 空间：O(1)
## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
