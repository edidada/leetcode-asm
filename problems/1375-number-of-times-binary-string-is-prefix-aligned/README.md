# 1375. Number of Times Binary String Is Prefix-Aligned

[LeetCode](https://leetcode.com/problems/number-of-times-binary-string-is-prefix-aligned/)

## 思路

设 `flip[i]` 把第 `flip[i]` 个灯泡点亮。前 `i` 个灯泡全亮，等价于「被点亮的灯泡编号最大值恰好等于 `i`」——因为恰好亮了 `i` 个灯，最大值是 `i` 就说明亮的正是 `1..i`。

扫一遍维护前缀最大值，等于下标加一时答案加一。

## 复杂度

- 时间：O(n)
- 空间：O(1)
## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
