# 3302. Find the Lexicographically Smallest Valid Sequence（GAS 版）

[LeetCode](https://leetcode.com/problems/find-the-lexicographically-smallest-valid-sequence/)

## 思路

先预处理：g[i] 表示 word2 的后缀能在 word1[i..] 中精确匹配的最大长度（从右往左贪心）；h[i] = max(h[i+1], g[i+1]+1) 表示还剩一次错配机会时的最大可匹配长度。然后从左到右贪心取最小下标：字符相同且剩余部分可行（未用错配时看 h，已用看 g）就取；否则若还有错配机会且 g 足够，就把这个位置当错配处用掉。中途找不到合法位置则无解。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n + m)
- 空间：O(n)

> LeetCode does not accept assembly submissions; verified by the C test driver locally and in CI.
