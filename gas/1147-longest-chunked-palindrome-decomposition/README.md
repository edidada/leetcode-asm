# 1147. Longest Chunked Palindrome Decomposition（GAS 版）

[LeetCode](https://leetcode.com/problems/longest-chunked-palindrome-decomposition/)

## 思路

贪心 + 双指针：

- `l` 指向左端，`r` 指向右端，从长度 1 开始，尝试让左片段 `text[l..l+len)` 与右片段 `text[r-len+1..r]` 相等；
- 一旦相等，就把它们算作两段，`l += len`、`r -= len`，回到长度 1 继续；
- 若尝试到左右区间重叠（`l + len - 1 > r - len + 1` 的边界）仍不相等，说明剩下的中间部分整体算作一段，结束。

贪心成立：越早取到最短的相等前后缀，剩下的部分能切出的段数就越多。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n²)，n ≤ 1000
- 空间：O(1)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。