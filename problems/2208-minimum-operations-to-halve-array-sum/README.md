# 2208. Minimum Operations to Halve Array Sum

[LeetCode](https://leetcode.com/problems/minimum-operations-to-halve-array-sum/)

## 思路

每次把当前最大的元素减半，直到总和不超过原始总和的一半。

为了完全不使用浮点，所有元素在内部放大 `2^32` 倍存成 64 位整数，总和用
两个 64 位寄存器表示的 128 位整数维护，目标值为 `S << 31`。这样减半操作
在 32 次以内都是精确的，判断 `total <= target` 也只用整数比较。
取最大值借助 64 位大顶堆完成。

## 复杂度

- 时间：O((n + k) log n)，k 为操作次数
- 空间：O(n)（堆的静态缓冲区）

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
