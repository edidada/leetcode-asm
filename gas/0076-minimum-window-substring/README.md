# 76. Minimum Window Substring

[LeetCode](https://leetcode.com/problems/minimum-window-substring/)

## 思路

先统计 t 的字符需求与不同字符种数 required，再用滑动窗口扫 s，用 formed 记录已达到需求的字符种数；每次 formed == required 时先更新最优窗口，再右移左边界收缩。

## 复杂度

- 时间 O(n+m)，空间 O(1)

## 文件

- `solution.s`：GAS / AT&T 语法（System V ABI）实现
- `test.c`：C 测试驱动（固定用例 + 与参考实现对拍）

> LeetCode 不直接支持汇编提交，本题在 `linux_gas` 分支以 GAS 重写，逻辑与 NASM 版一致，同样由 CI 的 C 测试程序验证。