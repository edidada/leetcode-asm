# 761. Special Binary String

[LeetCode](https://leetcode.com/problems/special-binary-string/)

## 思路

特殊串的递归结构很固定：每个特殊串都能拆成若干连续特殊子串，且形如 `1 + 内部特殊串 + 0`。对内部递归求解后，把同一层所有块按字典序降序拼接（'1' > '0'，所以直接字符串比较即可），就是字典序最大的结果。

## 复杂度

- 时间：O(n² log n)（块数少，实际很小）
- 空间：O(n²) 递归缓冲

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。