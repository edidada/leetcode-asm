# 2486. Append Characters to String to Make Subsequence

[LeetCode](https://leetcode.com/problems/append-characters-to-string-to-make-subsequence/)

## 思路

双指针扫描：`i` 指向 `s`，`j` 指向 `t`。若 `s[i] == t[j]` 则 `j` 前进，
否则只移动 `i`。扫描结束后，`j` 之后尚未匹配的字符都必须追加到 `s` 末尾，
答案为 `len(t) - j`。

## 复杂度

- 时间：O(|s| + |t|)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
