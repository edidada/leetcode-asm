# 30. Substring with Concatenation of All Words

[LeetCode](https://leetcode.com/problems/substring-with-concatenation-of-all-words/)

## 思路

L = words[0] 长度、need = L·wordsSize。逐起点检查窗口：依次切出 wordsSize 段长度 L 的子串，在未占用的词里线性匹配并标记，全部命中就记录起点。used[] 与结果数组都在 .bss。

## 复杂度

- 时间 O(n · wordsSize · L)，空间 O(wordsSize)

## 文件

- `solution.s`：GAS / AT&T 语法（System V ABI）实现
- `test.c`：C 测试驱动（固定用例 + 与参考实现对拍）

> LeetCode 不直接支持汇编提交，本题在 `linux_gas` 分支以 GAS 重写，逻辑与 NASM 版一致，同样由 CI 的 C 测试程序验证。
