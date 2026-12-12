# 3398. Smallest Substring With Identical Characters I（GAS 版）

[LeetCode](https://leetcode.com/problems/smallest-substring-with-identical-characters-i/)

## 思路

答案显然随允许的最大长度 `L` 单调：`L` 越大越容易满足。从小到大枚举 `L`：

- 把字符串按连续相同字符分段，设某段长度为 `run`；
- 这段里要让任意 `L+1` 个连续字符不全相同，需要翻转 `run / (L + 1)` 次。

所有段所需翻转次数之和不超过 `numOps` 时，`L` 即为答案。题目数据规模小，
直接枚举即可。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n²)
- 空间：O(1)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
