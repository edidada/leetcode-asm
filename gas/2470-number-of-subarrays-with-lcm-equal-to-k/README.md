# 2470. Number of Subarrays With LCM Equal to K（GAS 版）

[LeetCode](https://leetcode.com/problems/number-of-subarrays-with-lcm-equal-to-k/)

## 思路

固定左端点，向右扩展子数组并维护当前 LCM。由于新增元素只会让 LCM
变大（成为原 LCM 的倍数），一旦 LCM 大于 `k` 就可以终止该左端点的枚举。
LCM 等于 `k` 时答案加一。

## GAS 要点

- 64 位除法用 divq，被除数由 rdx:rax 给出。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n^2)
- 空间：O(1)

