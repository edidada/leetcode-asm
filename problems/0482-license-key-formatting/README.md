# 482. License Key Formatting

[LeetCode](https://leetcode.com/problems/license-key-formatting/)

## 思路

先统计去掉 '-' 后剩余字符数 `cnt`，首组长度取 `cnt % k`（为 0 则取 k），然后顺序输出大写字符并在组间插入 '-'。

## 复杂度

- 时间 O(n)，空间 O(n) 输出

## 文件

- `solution.asm` / `solution.s`：NASM / GAS 实现
- `test.c`：C 测试驱动（固定用例）

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
