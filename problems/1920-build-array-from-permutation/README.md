# 1920. Build Array from Permutation

[LeetCode](https://leetcode.com/problems/build-array-from-permutation/)

## 思路

result[i] = nums[nums[i]]，直接按公式构造结果数组。

## 复杂度

- 时间：O(n)
- 空间：O(n)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
