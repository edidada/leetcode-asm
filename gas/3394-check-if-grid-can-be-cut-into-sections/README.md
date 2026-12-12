# 3394. Check if Grid can be Cut into Sections（GAS 版）

[LeetCode](https://leetcode.com/problems/check-if-grid-can-be-cut-into-sections/)

## 思路

两刀方向必须一致，因此分别验证“两条竖线”与“两条横线”：

- 取每个矩形的 x 区间 `[x1, x2]`，按 `x1` 排序，扫描时若当前 `x1 >= cur_end`
  说明出现了一段新的不重叠区间，组数加一；
- y 方向同理。

任意方向合并后得到至少 3 组，就说明可以切出 3 段。

区间用 64 位键 `(start << 32) | end` 打包，排序一次即可同时比较起点和终点。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n log n)
- 空间：O(n)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
