# 3365. Rearrange K Substrings to Form Target String（GAS 版）

[LeetCode](https://leetcode.com/problems/rearrange-k-substrings-to-form-target-string/)

## 思路

把 `s` 和 `t` 都切成 `k` 个长度为 `n/k` 的块。`s` 能重排成 `t` 当且仅当两边的块多重集合相同。

对块的下标按块内容排序，然后逐块比较即可，无需哈希，避免碰撞。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n log k)
- 空间：O(k)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
