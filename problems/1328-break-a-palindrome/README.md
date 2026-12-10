# 1328. Break a Palindrome

[LeetCode](https://leetcode.com/problems/break-a-palindrome/)

## 思路

要得到「字典序最小且不是回文」的串：

1. 长度为 1 时无法破坏，返回空串；
2. 从左往右看前半部分，把第一个不是 `'a'` 的字符改成 `'a'`（改动越靠左字典序越小）；
3. 若前半部分全是 `'a'`，说明改前面的任何位置都无法破坏回文，此时把最后一个字符改成 `'b'`（改动越靠右字典序越小）。

## 复杂度

- 时间：O(n)
- 空间：O(1)
## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
