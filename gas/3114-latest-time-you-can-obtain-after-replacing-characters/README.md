# 3114. Latest Time You Can Obtain After Replacing Characters（GAS 版）

[LeetCode](https://leetcode.com/problems/latest-time-you-can-obtain-after-replacing-characters/)

## 思路

贪心替换。小时十位为 `?` 时，若小时个位不超过 `3` 或也是 `?` 则填 `2`，否则填 `1`；小时个位为 `?` 时，若十位是 `2` 填 `3`，否则填 `9`。分钟十位最大为 `5`，分钟个位最大为 `9`。

## GAS 要点

- 字节读取统一用 movzbl，保证高 24 位清零。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(1)
- 空间：O(1)

