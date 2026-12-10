# 1220. Count Vowels Permutation

[LeetCode](https://leetcode.com/problems/count-vowels-permutation/)

## 思路

按「结尾元音」设 5 个状态，转移规则由题面反推：

```
na = e + i + u
ne = a + i
ni = e + o
no = i
nu = i + o
```

每一步对 1e9+7 取模，`n-1` 步后把 5 个状态求和再取模。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。