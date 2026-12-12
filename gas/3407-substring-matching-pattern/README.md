# 3407. Substring Matching Pattern（GAS 版）

[LeetCode](https://leetcode.com/problems/substring-matching-pattern/)

## 思路

模式串 `p` 中恰好有一个 `'*'`，它可以替换成任意（可为空的）字符串。把 `p`
拆成 `pre` 和 `suf`，则 `s` 中必须存在位置 `i`：

- `s[i..i+|pre|-1] == pre`；
- 并且 `suf` 出现在 `s[i+|pre| ..]` 中（即后缀的起始位置不小于
  `i + |pre|`，前后缀不能重叠）。

枚举 `i` 检查前缀，再从 `i+|pre|` 起枚举后缀的起点即可。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(|s|²)
- 空间：O(1)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
