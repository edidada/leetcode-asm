# 1860. Incremental Memory Leak

[LeetCode](https://leetcode.com/problems/incremental-memory-leak/)

## 思路

直接按秒模拟。第 `i` 秒分配 `i` 位：选择剩余内存较多的内存条，若两者相等则选择
`memory1`。当两块内存都无法容纳 `i` 位时，`i` 就是崩溃时间，返回此时两块内存的
剩余量和 `i`。

## 复杂度

- 时间：O(sqrt(memory1 + memory2))
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
