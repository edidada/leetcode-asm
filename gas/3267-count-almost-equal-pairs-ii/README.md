# 3267. Count Almost Equal Pairs II（GAS 版）

[LeetCode](https://leetcode.com/problems/count-almost-equal-pairs-ii/)

## 思路

把每个数补前导零到 10 位，取其数字多重集合的升序签名。只有签名相同的数对
才可能通过一次交换相等。预处理签名后按签名比较即可快速排除大部分数对，
组内再用「不同位数为 0 或 2 且交叉相等」判断。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n^2 * d)（d = 10），预处理 O(n d log d)
- 空间：O(n d)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
