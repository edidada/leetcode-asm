# 3561. Resulting String After Adjacent Removals

[LeetCode](https://leetcode.com/problems/resulting-string-after-adjacent-removals/)

## 思路

用栈扫描：栈顶与当前字符在字母表上相邻（含 a/z 环绕）就弹出，否则入栈，栈内容即最终结果。

## 复杂度

- 时间：O(n)
- 空间：O(n)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
