# 1389. Create Target Array in the Given Order

[LeetCode](https://leetcode.com/problems/create-target-array-in-the-given-order/)

## 思路

按顺序处理每个元素：把 `nums[i]` 插入到目标数组的第 `index[i]` 个位置。插入前，先把该位置及其右侧的元素整体后移一位。

## 复杂度

- 时间：O(n^2)（最坏情况每次插入都要移动 O(n) 个元素）
- 空间：O(n)（返回结果）

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
