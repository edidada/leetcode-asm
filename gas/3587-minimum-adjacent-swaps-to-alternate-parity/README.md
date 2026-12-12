# 3587. Minimum Adjacent Swaps to Alternate Parity（GAS 版）

[LeetCode](https://leetcode.com/problems/minimum-adjacent-swaps-to-alternate-parity/)

## 思路

相邻交换的最少次数等于将各奇偶元素放到目标位置后的位移之和。记录偶数与奇数出现的下标；若两类数量差超过 1 则返回 -1。若偶数更多，只能把偶数放在下标 `0,2,4,...`；奇数更多时相反；数量相等时两种方案都尝试，取较小值。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(n)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
