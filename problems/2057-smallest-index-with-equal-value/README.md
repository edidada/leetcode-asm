# 2057. Smallest Index With Equal Value

[LeetCode](https://leetcode.com/problems/smallest-index-with-equal-value/)

## 思路

下标从 0 开始递增，计算 `i % 10` 并与 `nums[i]` 比较，
返回第一个相等的下标；全部不满足则返回 -1。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
