# 3234. Count the Number of Substrings With Dominant Ones（GAS 版）

[LeetCode](https://leetcode.com/problems/count-the-number-of-substrings-with-dominant-ones/)

## 思路

固定左端点 `i`，用 `nextZero` 数组跳过开头的全 1 段并加上它们的贡献。
之后每次跨过一个 0，就一次跳过它后面连续的全 1 段：

- 设当前有 `z` 个 0、子串中 0 之前有 `o` 个 1，本段有 `run` 个 1；
- 需要的额外 1 个数为 `need = max(0, z*z - o)`；
- 若 `need <= run`，这一段贡献 `run - need + 1` 个子串。

当 `z*z > n` 时后面不可能再满足条件，直接退出。每个左端点最多访问
`O(sqrt(n))` 个零组，因此总复杂度 `O(n * sqrt(n))`。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n * sqrt(n))
- 空间：O(n)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
