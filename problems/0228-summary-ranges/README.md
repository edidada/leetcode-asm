# 228. Summary Ranges

[LeetCode](https://leetcode.com/problems/summary-ranges/)

## 思路

顺序扫描，遇到不连续处收一个区间：单点写数字，区间写 `a->b`；字符串写入静态缓冲区。

## 复杂度

- 时间 O(n)，空间 O(n) 输出

## 文件

- `solution.asm` / `solution.s`：NASM / GAS 实现
- `test.c`：C 测试驱动（固定用例）

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
