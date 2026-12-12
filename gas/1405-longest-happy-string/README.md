# 1405. Longest Happy String（GAS 版）

[LeetCode](https://leetcode.com/problems/longest-happy-string/)

## 思路

贪心：每次从剩余最多的字符里取，但连续同字符不能超过 2 个。

做法是维护 `a/b/c` 三个计数与当前串尾字符及其连续次数。每轮在"不与尾部连续超限"的字符中选剩余最多的那个追加；若剩余最多的字符会超限（尾部已连续 2 个且它是最大值），就取次大的。直到三个计数都为 0 或无法再追加为止。

实现要点：尾部连续次数只跟踪最后加入的字符，取次大值时比较三者即可。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(a+b+c)
- 空间：O(a+b+c)（结果缓冲）

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
