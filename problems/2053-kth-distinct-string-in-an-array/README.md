# 2053. Kth Distinct String in an Array

[LeetCode](https://leetcode.com/problems/kth-distinct-string-in-an-array/)

## 思路

按顺序检查每个字符串，统计它在整个数组中出现的次数。若次数为 1，就将 `k` 减一；当 `k` 减到 0 时，当前字符串就是答案。遍历结束后仍未找到，返回空字符串。

## 复杂度

- 时间：O(n^2·L)，L 为字符串最大长度
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
