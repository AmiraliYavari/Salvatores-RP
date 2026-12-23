Each minigame has a selection of customisable settings.  
You can send these through the `data = {}` table.

Refer back to this documentation if you need any guidance.

# Anagram |

```lua
exports.mgc:start_game({
    game = 'anagram',
    data = {
        loading_time = 5000, -- زمان صرف شده قبل از شروع بازی
        difficulty = 1, -- increases difficulty; see word list in Anagram.js | سختی
        guesses = 5, -- حداکثر حدس مجاز است
        timer = 30000 --کل محدودیت زمانی (میلی‌ثانیه)
    }
}, function(result)
    if result.success then
        print(('Game %s completed successfully'):format(result.game))
    else
        print(('Game %s failed'):format(result.game))
    end
end)
```

# Bit Flip

```lua
exports.mgc:start_game({
    game = 'bit_flip', 
    data = {
        length = 3, -- طول توالی کد برای حل
        timer = 30000 --کل محدودیت زمانی (میلی‌ثانیه) 
    }
}, function(result)
    if result.success then
        print(('Game %s completed successfully'):format(result.game))
    else
        print(('Game %s failed'):format(result.game))
    end
end)
```

# Button Mash

```lua
exports.mgc:start_game({
    game = 'button_mash',
    data = {
        difficulty = 3 -- بالاتر = نیاز به ضربه زدن سریع‌تر
    }
}, function(result)
    if result.success then
        print(('Game %s completed successfully'):format(result.game))
    else
        print(('Game %s failed'):format(result.game))
    end
end)
```

# Chip Hack

```lua
exports.mgc:start_game({
    game = 'chip_hack',
    data = {
        loading_time = 5000, -- تاخیر قبل از شروع بازی
        chips = 3, -- تعداد تراشه‌هایی که باید پیدا شوند
        timer = 30000 -- محدودیت زمانی کل
    }
}, function(result)
    if result.success then
        print(('Game %s completed successfully'):format(result.game))
    else
        print(('Game %s failed'):format(result.game))
    end
end)
```

# Circuit Trace

```lua
exports.mgc:start_game({
    game = 'circuit_trace',
    data = {
        timer = 15000 -- کل زمان مجاز برای ردیابی مدار
    }
}, function(result)
    if result.success then
        print(('Game %s completed successfully'):format(result.game))
    else
        print(('Game %s failed'):format(result.game))
    end
end)
```

# Code Drop

```lua
exports.mgc:start_game({
    game = 'code_drop',
    data = {
        bit_speed = 1.2, -- سرعت سقوط بیت‌ها
        spawn_interval = 700, -- فاصله بین تخم ریزی ها
        target_score = 10, -- برای برد گلزنی کنید
        max_misses = 5 -- از دست دادن قبل از شکست
    }
}, function(result)
    if result.success then
        print(('Game %s completed successfully'):format(result.game))
    else
        print(('Game %s failed'):format(result.game))
    end
end)
```

# Frequency Jam

```lua
exports.mgc:start_game({
    game = 'frequency_jam',
    data = {
        dials = 3, --تعداد صفحه‌های مدرج برای تراز کردن
        timer = 150000, -- کل زمان مجاز
        precision = 3 -- تحمل؛ کوچکتر = محکم تر
    }
}, function(result)
    if result.success then
        print(('Game %s completed successfully'):format(result.game))
    else
        print(('Game %s failed'):format(result.game))
    end
end)
```

# Hangman

```lua
exports.mgc:start_game({
    game = 'hangman',
    data = {
        loading_time = 5000, -- تاخیر بارگیری قبل از شروع
        difficulty = 3, -- بالاتر = کلمات سخت تر
        timer = 45000 -- کل زمان مجاز
    }
}, function(result)
    if result.success then
        print(('Game %s completed successfully'):format(result.game))
    else
        print(('Game %s failed'):format(result.game))
    end
end)
```

# Key Drop

```lua
exports.mgc:start_game({
    game = 'key_drop',
    data = {
        score_limit = 10, -- تعداد کلیدهای صحیح برای برنده شدن
        miss_limit = 5, -- قبل از شکست، خطاهای مجاز
        fall_delay = 2000, -- وقت افتادن کلیدهاست
        new_letter_delay = 3000 --زمان بین قطره ها
    }
}, function(result)
    if result.success then
        print(('Game %s completed successfully'):format(result.game))
    else
        print(('Game %s failed'):format(result.game))
    end
end)
```

# Packet Snatch

```lua
exports.mgc:start_game({
    game = 'packet_snatch',
    data = {
        packet_count = 25, -- تعداد بسته‌هایی که باید حذف شوند
        allowed_misses = 5, -- حداکثر اشتباه مجاز
        duration = 15000, -- مدت زمان کل راند (میلی‌ثانیه)
        spawn_interval = 800,--فاصله بین قطره ها 
        fall_duration = 3000,-- سرعت سقوط
        legit_chance = 0.65 -- احتمال معتبر بودن بسته
    }
}, function(result)
    if result.success then
        print(('Game %s completed successfully'):format(result.game))
    else
        print(('Game %s failed'):format(result.game))
    end
end)
```

# Pattern Lock

```lua
exports.mgc:start_game({
    game = 'pattern_lock',
    data = {
        timer = 15000 -- کل زمان مجاز برای رسم الگو
    }
}, function(result)
    if result.success then
        print(('Game %s completed successfully'):format(result.game))
    else
        print(('Game %s failed'):format(result.game))
    end
end)
```

# Pincode

```lua
exports.mgc:start_game({
    game = 'pincode',
    data = {
        difficulty = 4 -- تعداد ارقام مورد نیاز؛ بالاتر = سخت‌تر
    }
}, function(result)
    if result.success then
        print(('Game %s completed successfully'):format(result.game))
    else
        print(('Game %s failed'):format(result.game))
    end
end)
```

# Pulse Sync

```lua
exports.mgc:start_game({
    game = 'pulse_sync',
    data = {
        rounds = 1, -- تعداد پالس‌ها برای همگام‌سازی
        zone_width = 10, -- عرض منطقه موفقیت
        pulse_duration = 2500, -- هر پالس چند میلی‌ثانیه طول می‌کشد
        delay_between = 1000 -- تاخیر بین راندها
    }
}, function(result)
    if result.success then
        print(('Game %s completed successfully'):format(result.game))
    else
        print(('Game %s failed'):format(result.game))
    end
end)
```

# Safe Crack

```lua
exports.mgc:start_game({
    game = 'safe_crack',
    data = {
        difficulty = 3 -- تعداد لیوان‌هایی که باید هم‌تراز شوند
    }
}, function(result)
    if result.success then
        print(('Game %s completed successfully'):format(result.game))
    else
        print(('Game %s failed'):format(result.game))
    end
end)
```

# Signal Wave

```lua
exports.mgc:start_game({
    game = 'signal_wave',
    data = {
        match_threshold = 0.1, -- تحمل تشابه موج
        adjust_step = 0.05, -- افزایش تعدیل
        wave_length = 200, -- اندازه نمونه موج
        amplitude_range = {0.5, 2.0}, -- دامنه دامنه
        frequency_range = {0.5, 2.0}, -- محدوده فرکانس
        timer = 500 -- زمان در هر موج
    }
}, function(result)
    if result.success then
        print(('Game %s completed successfully'):format(result.game))
    else
        print(('Game %s failed'):format(result.game))
    end
end)
```

# Skill Bar

```lua
exports.mgc:start_game({
    game = 'skill_bar',
    data = {
        icon = "fa-solid fa-fish", -- نماد نشان داده شده در نوار
        orientation = 1, -- ۱ = افقی، ۲ = عمودی
        area_size = 20, -- اندازه منطقه موفقیت
        perfect_area_size = 4, -- کوچکتر = محکم‌تر "ضربه بی‌نقص"
        speed = 1.0, -- سرعت نوار
        moving_icon = true, -- نماد در طول نوار حرکت می کند
        icon_speed = 1.0 -- سرعت حرکت آیکون
    }
}, function(result)
    if result.success then
        print(('Game %s completed successfully'):format(result.game))
    else
        print(('Game %s failed'):format(result.game))
    end
end)
```

# Skill Circle

```lua
exports.mgc:start_game({
    game = 'skill_circle',
    data = {
        icon = "fa-solid fa-gear", -- نماد دایره
        speed = 0.8, -- سرعت چرخش
        area_size = 4 -- اندازه منطقه هدف
    }
}, function(result)
    if result.success then
        print(('Game %s completed successfully'):format(result.game))
    else
        print(('Game %s failed'):format(result.game))
    end
end)
```

# Tile Shift

```lua
exports.mgc:start_game({
    game = 'tile_shift',
    data = {
        grid_size = 3, -- اندازه شبکه پازل کاشی
        timer = 30000 -- محدودیت زمانی کل
    }
}, function(result)
    if result.success then
        print(('Game %s completed successfully'):format(result.game))
    else
        print(('Game %s failed'):format(result.game))
    end
end)
```

# Whack Flash

```lua
exports.mgc:start_game({
    game = 'whack_flash',
    data = {
        total_hits = 10, -- مقدار ضربه‌ای که بازیکن باید بزند
        max_misses = 3, -- مقداری که می توانند از دست بدهند
        flash_duration = 1000 -- مدت زمان فلش
    }
}, function(result)
    if result.success then
        print(('Game %s completed successfully'):format(result.game))
    else
        print(('Game %s failed'):format(result.game))
    end
end)
```

# Wire Cut

```lua
exports.mgc:start_game({
    game = 'wire_cut',
    data = {
        timer = 30000, -- محدودیت زمانی کل
        chances = 4 -- اشتباهات مجاز قبل از شکست
    }
}, function(result)
    if result.success then
        print(('Game %s completed successfully'):format(result.game))
    else
        print(('Game %s failed'):format(result.game))
    end
end)
```

---

**All games** return:

```lua
{
    success = true or false,
    game = "game_name"
}
```
