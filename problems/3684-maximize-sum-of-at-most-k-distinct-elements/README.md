# 3684. Maximize Sum of At Most K Distinct Elements

[LeetCode](https://leetcode.com/problems/maximize-sum-of-at-most-k-distinct-elements/)

## 思路

要让和最大，显然优先选值大的元素；又要求互不相同，所以：

1. 去重（`n <= 100`，直接线性查重）；
2. 降序排序（插入排序）；
3. 取前 `min(k, 去重个数)` 个返回。

## 复杂度

- 时间：O(n²)
- 空间：O(n)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
