# 3684. Maximize Sum of At Most K Distinct Elements（GAS 版）

[LeetCode](https://leetcode.com/problems/maximize-sum-of-at-most-k-distinct-elements/)

## 思路

要让和最大，显然优先选值大的元素；又要求互不相同，所以：

1. 去重（`n <= 100`，直接线性查重）；
2. 降序排序（插入排序）；
3. 取前 `min(k, 去重个数)` 个返回。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n²)
- 空间：O(n)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
