# 2824. Count Pairs Whose Sum is Less than Target

[LeetCode](https://leetcode.com/problems/count-pairs-whose-sum-is-less-than-target/)

## 思路

直接枚举所有下标对 `i < j`，若 `nums[i] + nums[j] < target` 则计数器加一。

## 复杂度

- 时间：O(n²)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
