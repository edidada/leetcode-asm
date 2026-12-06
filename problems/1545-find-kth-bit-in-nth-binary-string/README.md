# 1545. Find Kth Bit in Nth Binary String

[LeetCode](https://leetcode.com/problems/find-kth-bit-in-nth-binary-string/)

## 思路

利用递归结构 `S(n) = S(n-1) + "1" + reverse(invert(S(n-1)))`：
若 k 在左半部分则继续查 `S(n-1)`；若在中间直接返回 `1`；若在右半部分，
把 k 映射为对称位置 `len-k+1` 并翻转反转标记。迭代到 `n == 1`。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
