# 1247. Minimum Swaps to Make Strings Equal（GAS 版）

[LeetCode](https://leetcode.com/problems/minimum-swaps-to-make-strings-equal/)

## 思路

贪心配对。扫描两个字符串，找出两类不一致的下标：

- `x` 类：`s1[i]='x' 且 s2[i]='y'`
- `y` 类：`s1[i]='y' 且 s2[i]='x'`

每两个同类下标用 1 次交换就能同时修好；每两个异类下标需要 2 次交换。若两类总数之和为奇数则无解。

答案即 `x/2 + y/2 + 2*(x%2)`。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)
## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
