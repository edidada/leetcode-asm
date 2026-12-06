# 1963. Minimum Number of Swaps to Make the String Balanced

[LeetCode](https://leetcode.com/problems/minimum-number-of-swaps-to-make-the-string-balanced/)

## 思路

扫描字符串，维护已出现的 `[` 与 `]` 数量。若某一时刻 `]` 比 `[` 多 `d` 个，说明有 `d` 层右括号没有被匹配。记所有时刻中最大的 `d` 为 `maxDiff`。

一次交换可以把一个 `]` 换到后面、一个 `[` 换到前面，从而同时消除两层不平衡，因此答案为 `(maxDiff + 1) / 2`。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
