# 17. Letter Combinations of a Phone Number

[LeetCode](https://leetcode.com/problems/letter-combinations-of-a-phone-number/)

## 思路

回溯：按位取 digits[depth] 对应的字母表（2..9 映射成 8 组，按 4 字节对齐存），走到末位就 malloc 出字符串存进静态指针数组。

## 复杂度

- 时间 O(4^n · n)，空间 O(n) 递归深度 + 输出

## 文件

- `solution.s`：GAS / AT&T 语法（System V ABI）实现
- `test.c`：C 测试驱动（固定用例 + 与参考实现对拍）

> LeetCode 不直接支持汇编提交，本题在 `linux_gas` 分支以 GAS 重写，逻辑与 NASM 版一致，同样由 CI 的 C 测试程序验证。
