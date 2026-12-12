# 3795. Minimum Subarray Length With Distinct Sum At Least K（GAS 版）

[LeetCode](https://leetcode.com/problems/minimum-subarray-length-with-distinct-sum-at-least-k/)

## 思路

滑动窗口：右端扩张时把新值加入计数，首次出现才累加进「不同值之和」；和达 `k` 后不断收缩左端，并用窗口长度更新答案。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(max(nums))

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
