# 2193. Minimum Number of Moves to Make Palindrome（GAS 版）

[LeetCode](https://leetcode.com/problems/minimum-number-of-moves-to-make-palindrome/)

## 思路

双指针 `i`、`j = n-1-i`：

- 若 `s[i] == s[j]`，本对已就位，直接缩进；
- 否则在 `(i, j)` 内从右往左找与 `s[i]` 相同的字符 `k`，把它冒泡到 `j`，代价 `j-k`；
- 若找不到，说明 `s[i]` 就是那个落单的中间字符，把它往右挪一格（代价 1），`i` 不动继续处理。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n²)
- 空间：O(n)

> LeetCode does not accept assembly submissions; verified by the C test driver locally and in CI.
