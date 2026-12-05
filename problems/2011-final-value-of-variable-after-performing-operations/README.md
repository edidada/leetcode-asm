# 2011. Final Value of Variable After Performing Operations

[LeetCode](https://leetcode.com/problems/final-value-of-variable-after-performing-operations/)

## 思路

四种操作 `"++X"`、`"X++"`、`"--X"`、`"X--"` 的第 2 个字符分别是
`'+'` 或 `'-'`，因此只需检查 `operations[i][1]` 即可决定 `x` 加一还是减一。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
