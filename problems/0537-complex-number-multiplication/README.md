# 537. Complex Number Multiplication

[LeetCode](https://leetcode.com/problems/complex-number-multiplication/)

## 思路

按 `+` 和 `i` 切分，解析出 a、b、c、d，用 (ac−bd) + (ad+bc)i 计算，再统一格式化为 `real+imagi`。

## 复杂度

- 时间：O(len)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。