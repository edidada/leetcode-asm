# 2453. Destroy Sequential Targets

[LeetCode](https://leetcode.com/problems/destroy-sequential-targets/)

## 思路

按 `nums[i] % space` 分组，同一余数中的目标可以被同一条链全部摧毁。取元素最多的组，答案为该组中最小的元素。由于余数范围可能很大，使用开放寻址哈希表统计每组的大小和最小值。

## 复杂度

- 时间：O(n)
- 空间：O(n)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
