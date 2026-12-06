# 1712. Ways to Split Array Into Three Subarrays

[LeetCode](https://leetcode.com/problems/ways-to-split-array-into-three-subarrays/)

## 思路

设前缀和为 `prefix`，第一段结束于 `i`，第二段结束于 `j`，则两段约束为：

```
prefix[i] <= prefix[j] - prefix[i]
prefix[j] - prefix[i] <= total - prefix[j]
```

整理后得到 `prefix[j]` 的上下界。`i` 增大时，这两个界都单调不减，因此可以用两个指针 `l`、`r` 维护合法的 `j` 区间，答案累加 `r - l`。最后对 `10^9 + 7` 取模。

## 复杂度

- 时间：O(n)
- 空间：O(n)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
