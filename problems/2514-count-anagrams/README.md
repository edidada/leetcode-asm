# 2514. Count Anagrams

[LeetCode](https://leetcode.com/problems/count-anagrams/)

## 思路

把字符串按空格拆成单词。长度为 `L` 的单词含各字母频次 `c1, c2, ...` 时，
其不同排列数为

```
L! / (c1! * c2! * ...)
```

所有单词的排列数相乘即为答案。先预处理阶乘与逆阶乘，逆阶乘由费马小定理
`inv(x) = x^(MOD-2)` 和快速幂得到；逐词统计频次并累乘。

## 复杂度

- 时间：O(n + MOD 的对数)
- 空间：O(n)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
