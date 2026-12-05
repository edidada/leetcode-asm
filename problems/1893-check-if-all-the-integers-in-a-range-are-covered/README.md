# 1893. Check if All the Integers in a Range Are Covered

[LeetCode](https://leetcode.com/problems/check-if-all-the-integers-in-a-range-are-covered/)

## 思路

数值范围只有 `1..50`，用一个 51 字节的布尔数组标记被区间覆盖的数。遍历所有区间，
把区间内每个位置置为已覆盖，最后检查 `[left, right]` 中是否每个数都被标记。

## 复杂度

- 时间：O(n * L + right - left)，L 为区间长度，总和受 50 限制
- 空间：O(1)，固定 51 字节

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
