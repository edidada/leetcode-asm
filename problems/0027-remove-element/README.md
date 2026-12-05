# 27. Remove Element

[LeetCode](https://leetcode.com/problems/remove-element/)

## 思路

快慢指针扫描数组，把所有不等于 val 的元素依次写到前面。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
