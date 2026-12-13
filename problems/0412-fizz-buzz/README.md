# 412. Fizz Buzz

[LeetCode](https://leetcode.com/problems/fizz-buzz/)

## 思路

逐个判断能否被 15/3/5 整除，命中时返回静态字符串，否则把数字格式化到缓冲区。

## 复杂度

- 时间 O(n)，空间 O(n) 输出

## 文件

- `solution.asm` / `solution.s`：NASM / GAS 实现
- `test.c`：C 测试驱动（固定用例）

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
