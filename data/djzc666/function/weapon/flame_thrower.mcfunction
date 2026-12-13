# 给喷火器（djzc666 喷火器系统）
# 无限火力：consumable 的 consume_seconds 设 3600 秒，长按期间一直处于"使用中"（using_item 为真），
#            正常游玩走不到消耗那一步，等于不消耗物品。
# 判定依据：custom_data.tags 含 djzc666.flame_thrower（与 advancement/tool/flame_thrower.json 对应）
give @s minecraft:charcoal[custom_data={tags:["djzc666.flame_thrower"]},custom_name={translate:"djzc.flame_thrower",fallback:"喷火器",color:"gold",italic:false},lore=[{translate:"djzc.flame_thrower.desc",fallback:"长按%1$s喷火，但是有点挡视野……",with:[{keybind:"key.use",color:"gold",bold:true}]}],consumable={animation:"brush",has_consume_particles:false,consume_seconds:3600,sound:"intentionally_empty"},enchantment_glint_override=false] 1
