# 3296. Minimum Number of Seconds to Make Mountain Height Zero（GAS 版）

[LeetCode](https://leetcode.com/problems/minimum-number-of-seconds-to-make-mountain-height-zero/)

## 思路

二分总时间 T。对于工人 w，若他贡献 x 个单位，耗时为
`w * (1 + 2 + ... + x) = w * x * (x+1) / 2`。固定 T 时每个工人能贡献的 x
可以二分求出，累加后判断是否达到 `mountainHeight`。答案具有单调性。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n * log H * log V)
- 空间：O(1)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
