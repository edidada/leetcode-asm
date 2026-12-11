# 2486. Append Characters to String to Make Subsequence（GAS 版）

[LeetCode](https://leetcode.com/problems/append-characters-to-string-to-make-subsequence/)

## 思路

双指针扫描：`i` 指向 `s`，`j` 指向 `t`。若 `s[i] == t[j]` 则 `j` 前进，
否则只移动 `i`。扫描结束后，`j` 之后尚未匹配的字符都必须追加到 `s` 末尾，
答案为 `len(t) - j`。

## GAS 要点

- 字节读取统一用 movzbl，保证高 24 位清零。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(|s| + |t|)
- 空间：O(1)

