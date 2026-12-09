# 2138. Divide a String Into Groups of Size k

[LeetCode](https://leetcode.com/problems/divide-a-string-into-groups-of-size-k/)

## 思路

按 `ceil(len / k)` 算出组数，逐组从原串取字符，越界位置用 `fill` 补齐，每组写入字符池并收集指针。

## 复杂度

- 时间：O(n)
- 空间：O(n)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
