# 224. Basic Calculator

[LeetCode](https://leetcode.com/problems/basic-calculator/)

## 思路

递归下降解析：`expr` 处理加减，`term` 处理数字、括号和一元负号，扫描位置放在静态变量里。

## 复杂度

- 时间 O(n)，空间 O(深度)

## 文件

- `solution.asm` / `solution.s`：NASM / GAS 实现
- `test.c`：C 测试驱动（固定用例）

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
