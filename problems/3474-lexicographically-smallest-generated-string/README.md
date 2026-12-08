# 3474. Lexicographically Smallest Generated String

[LeetCode](https://leetcode.com/problems/lexicographically-smallest-generated-string/)

## 思路

答案长度为 `n + m - 1`。

1. 先处理所有 `T`：把 `str2` 填到对应窗口，若与已经填入的字符冲突则无解。
2. 所有仍未确定的位置填 `'a'`，得到当前字典序最小的候选。
3. 从左到右检查每个 `F` 窗口：如果它恰好等于 `str2`，就把窗口中最后一个「未被 `T` 锁定」的位置改成 `'b'`；若不存在这样的位置则无解。

每个位置最多被修改一次，因此不会重复处理。

## 复杂度

- 时间：O(n * m)
- 空间：O(n + m)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
