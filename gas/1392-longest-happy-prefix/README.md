# 1392. Longest Happy Prefix（GAS 版）

[LeetCode](https://leetcode.com/problems/longest-happy-prefix/)

## 思路

「最长快乐前缀」就是最长的、既是真前缀又是后缀的子串，长度正好等于 KMP 失败函数 `pi` 的最后一个值。

标准 KMP 构造：

```
j = 0
for i in 1..n-1:
    while j > 0 and s[i] != s[j]: j = pi[j-1]
    if s[i] == s[j]: j++
    pi[i] = j
```

答案长度为 `pi[n-1]`（`n == 0/1` 时为 0），再把前 `pi[n-1]` 个字符复制出来即可。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(n)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
