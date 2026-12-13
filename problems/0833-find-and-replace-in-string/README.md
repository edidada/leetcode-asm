# 833. Find And Replace in String

先把所有「在 `indices[i]` 处能匹配 `sources[i]`」的位置登记进一张按下标索引的替换表（存
`i+1`，0 表示不替换）。然后从左到右重建字符串：命中替换点就整体写入 `targets[i]` 并把读指针
跳过 `sources[i]` 的长度，否则原样拷贝一个字符。

- 先 `strlen` 求出总长度再一次性 `malloc`，避免反复扩容。
- 同一个起点只会被第一个匹配到的 source 命中，与题意一致。