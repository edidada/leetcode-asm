# 3502. Minimum Cost to Reach Every Position（GAS 版）

[LeetCode](https://leetcode.com/problems/minimum-cost-to-reach-every-position/)

## 思路

到达位置 `i` 的最小花费等于 `cost[0..i]` 的前缀最小值。一次扫描维护当前最小值并写入静态结果数组。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)（固定大小的静态缓冲区）

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
