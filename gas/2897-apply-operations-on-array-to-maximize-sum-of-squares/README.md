# 2897. Apply Operations on Array to Maximize Sum of Squares（GAS 版）

[LeetCode](https://leetcode.com/problems/apply-operations-on-array-to-maximize-sum-of-squares/)

## 思路

`(a AND b, a OR b)` 只把某一比特从较小的数搬到大数上，各比特在整份数组里的出现次数不变。

因此可以把每个比特尽量集中在少数元素上：按比特从高到低，把第 b 位的 `min(cnt_b, k)` 个副本全部塞进前 `min(cnt_b, k)` 个元素。于是第 i 个被选中的元素值为「cnt_b > i 的所有比特之和」，逐个平方求和并取模即可；i 只可能到 31。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(31 n)
- 空间：O(1)

> LeetCode does not accept assembly submissions; verified by the C test driver locally and in CI.
