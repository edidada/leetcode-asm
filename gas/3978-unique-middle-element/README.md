# 3978. Unique Middle Element（GAS 版）

[LeetCode](https://leetcode.com/problems/unique-middle-element/)

## 思路

取 `nums[n/2]` 作为中间元素，再一次线性扫描统计它的出现次数，等于 1 即为真。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
