# 3566. Partition Array into Two Equal Product Subsets

[LeetCode](https://leetcode.com/problems/partition-array-into-two-equal-product-subsets/)

## 思路

每个元素只能进入两个集合之一。DFS 枚举所有分配方式，分别维护两个集合的乘积；一旦某个乘积超过 `target` 就剪枝。分配完所有元素后，检查两个乘积是否都等于 `target`。

## 复杂度

- 时间：O(2^n)
- 空间：O(n)（递归栈）

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
