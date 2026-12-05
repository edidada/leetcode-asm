# 2154. Keep Multiplying Found Values by Two

[LeetCode](https://leetcode.com/problems/keep-multiplying-found-values-by-two/)

## 思路

用一个大小为 1001 的布尔集合记录 `nums` 中出现过的值。从 `original` 开始，只要该值仍在集合中就把 `original` 乘 2，直到它不再出现为止。

## 复杂度

- 时间：O(n + log original)，值域很小时可视为 O(n)
- 空间：O(1)（固定大小静态集合）

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
