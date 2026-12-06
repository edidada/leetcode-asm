# 1942. The Number of the Smallest Unoccupied Chair

[LeetCode](https://leetcode.com/problems/the-number-of-the-smallest-unoccupied-chair/)

## 思路

按到达时间排序朋友（到达时间互不相同）。维护 `chair_leave[c]` 表示椅子 `c` 的占用者会在何时离开：

- 若 `chair_leave[c] <= 当前到达时间`，说明椅子已经空出；
- 对每个朋友，从 0 号椅子开始找第一把空椅子，记下离开时间。

轮到目标朋友时，返回其分到的椅子编号即可。为便于测试，实现中先用插入排序得到到达顺序。

## 复杂度

- 时间：O(n²)
- 空间：O(n)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
