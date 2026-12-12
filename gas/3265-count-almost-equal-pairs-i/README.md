# 3265. Count Almost Equal Pairs I（GAS 版）

[LeetCode](https://leetcode.com/problems/count-almost-equal-pairs-i/)

## 思路

枚举所有数对。把两个数补前导零到相同长度后逐位比较：不同的位数必须为 0，
或者恰好为 2 且这两位上两数的数字交叉相等（交换一次即可相等）。补零允许
`30 -> 03 -> 3` 这类因前导零而位数不同的交换。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n^2 * d)，d 为位数（这里固定 10）
- 空间：O(1)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
