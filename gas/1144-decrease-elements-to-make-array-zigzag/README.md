# 1144. Decrease Elements To Make Array Zigzag（GAS 版）

[LeetCode](https://leetcode.com/problems/decrease-elements-to-make-array-zigzag/)

## 思路

只能「减小」元素，所以最终的锯齿形态一定是把某一类下标做成波峰：

- 形态 A：偶数下标的元素大于两侧邻居；
- 形态 B：奇数下标的元素大于两侧邻居。

对每种形态，遍历它的波峰位置，把 `nums[i]` 降到 `min(左邻, 右邻) - 1`（不存在的一侧忽略），代价是 `max(0, nums[i] - 目标值)`，累加。两种形态的代价取较小值。

只减小波峰、不动波谷，一定是最优的：波谷降低只会让约束更紧。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。