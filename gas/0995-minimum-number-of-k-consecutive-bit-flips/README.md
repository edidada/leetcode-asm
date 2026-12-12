# 995. Minimum Number of K Consecutive Bit Flips（GAS 版）

[LeetCode](https://leetcode.com/problems/minimum-number-of-k-consecutive-bit-flips/)

## 思路

从左往右扫，用差分数组 `flip[i]` 表示「从 i 开始的一次翻转」。维护当前覆盖位置 i 的翻转次数奇偶 `cur`：若 `nums[i] ^ cur == 0`，这个位置必须被翻，而且只能从 i 开始翻（更早开始会破坏已经处理好的前缀），于是 `ans++`、`cur` 取反、在 `i+k` 处打上结束标记；若 `i+k` 越界则说明无解。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(n)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。