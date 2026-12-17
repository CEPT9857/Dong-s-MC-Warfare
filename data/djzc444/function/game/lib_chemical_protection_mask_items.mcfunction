#把玩家身上（头槽以外）的化学防护面具重建回单独面具模型
#规则：头槽之外一律单独面具；armor.head 由 _mask/_full 用 item replace 负责（item modify 刷不动穿戴渲染）
#触发：每秒兜底（second.mcfunction），以及面具刚离开头槽时（_headless 里立刻跑一次）
data modify storage djzc444:cbrn_mask filter set value 'minecraft:paper[enchantments~[{enchantments:"djzc444:chemical_protection",levels:{min:1}}]]'
data modify storage djzc444:cbrn_mask modifier set value "djzc444:cbrn_mask_standalone"

# 背包 + 快捷栏 container.0..35
scoreboard players set #slot djzc444.cbrn_slot 0
execute store result storage djzc444:cbrn_mask slot int 1 run scoreboard players get #slot djzc444.cbrn_slot
function djzc444:game/lib_chemical_protection_mask_items/scan with storage djzc444:cbrn_mask

# 主手、副手、光标、合成格（不碰 armor.*）
function djzc444:game/lib_chemical_protection_mask_items/slots with storage djzc444:cbrn_mask

data remove storage djzc444:cbrn_mask slot