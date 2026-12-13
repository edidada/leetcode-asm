# 955. Delete Columns to Make Sorted II

维护 `sorted[i]`：第 `i` 行与第 `i-1` 行在**已保留**的列上是否已经严格递增。逐列扫描，
若某列上存在 `sorted[i] == false` 且 `strs[i][j] < strs[i-1][j]` 的相邻行，则这一列必须
整列删除；否则保留该列，并把满足 `strs[i][j] > strs[i-1][j]` 的行标记为已有序。

- 每列只做一次「检查」和一次「更新」遍历，时间 `O(列数 × 行数)`。
- `sorted` 用栈上 100 字节标记数组，无需堆分配。