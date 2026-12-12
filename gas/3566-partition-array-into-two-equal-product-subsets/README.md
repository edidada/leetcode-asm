# 3566. Partition Array into Two Equal Product Subsets（GAS 版）

[LeetCode](https://leetcode.com/problems/partition-array-into-two-equal-product-subsets/)

## 思路

每个元素只能进入两个集合之一。DFS 枚举所有分配方式，分别维护两个集合的乘积；一旦某个乘积超过 `target` 就剪枝。分配完所有元素后，检查两个乘积是否都等于 `target`。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(2^n)
- 空间：O(n)（递归栈）

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
