# 3393. Count Paths With the Given XOR Value（GAS 版）

[LeetCode](https://leetcode.com/problems/count-paths-with-the-given-xor-value/)

## 思路

`dp[c][v]` 表示走到当前行的第 `c` 列、路径异或值为 `v` 的方案数。因为只能
向右或向下走，可以按行、按列原地滚动：

```
new[c][v] = up[c][v ^ val] + left[c-1][v ^ val]
```

`dp[c]` 在处理该格之前保存的是上一行的结果，处理完即变成当前行，`dp[c-1]`
则是本行已更新过的左邻格。所有加法对 `1e9+7` 取模，最后输出
`dp[cols-1][k]`。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(m·n·16)
- 空间：O(n·16)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
