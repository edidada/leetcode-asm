# 4125. Find the Mirror Exception（GAS 版）

[LeetCode](https://leetcode.com/problems/find-the-mirror-exception/)

## 思路

把每个数的十进制位反转（前导零自然被去掉），再在数组里查找反转后的值，找不到就返回原数；全部都能找到则返回 -1。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n^2)
- 空间：O(1)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
