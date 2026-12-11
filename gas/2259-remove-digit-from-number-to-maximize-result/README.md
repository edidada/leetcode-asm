# 2259. Remove Digit From Number to Maximize Result（GAS 版）

[LeetCode](https://leetcode.com/problems/remove-digit-from-number-to-maximize-result/)

## 思路

删除不同位置的同一个数字后，结果长度相同，因此从左到右比较：

- 找到第一个出现的 `digit`，若它后一位比 `digit` 大，删掉它会让这一位变大，最优；
- 否则继续往后找，最终删除最后一个出现的 `digit`。

删除后把后面的字符整体左移一位。

## GAS 要点

- 字节读取统一用 movzbl，保证高 24 位清零。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)

