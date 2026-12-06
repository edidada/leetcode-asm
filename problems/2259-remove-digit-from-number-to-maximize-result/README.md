# 2259. Remove Digit From Number to Maximize Result

[LeetCode](https://leetcode.com/problems/remove-digit-from-number-to-maximize-result/)

## 思路

删除不同位置的同一个数字后，结果长度相同，因此从左到右比较：

- 找到第一个出现的 `digit`，若它后一位比 `digit` 大，删掉它会让这一位变大，最优；
- 否则继续往后找，最终删除最后一个出现的 `digit`。

删除后把后面的字符整体左移一位。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
