function CreateQuests(source)
    if GetResourceState('qs-inventory') ~= 'started' then
        Debug('qs-inventory not started, skipping banking quest creation.')
        return
    end

    local quest1 = exports['qs-inventory']:createQuest(source, {
        name = 'first_bank_deposit',
        title = 'Safe Start',
        description = 'Make your first deposit of money into your bank account.',
        reward = 150,
        requiredLevel = 0
    })

    local quest2 = exports['qs-inventory']:createQuest(source, {
        name = 'get_credit_card',
        title = 'Plastic Power',
        description = 'Obtain your first credit card.',
        reward = 200,
        requiredLevel = 1
    })

    local quest3 = exports['qs-inventory']:createQuest(source, {
        name = 'big_withdrawal',
        title = 'Big Withdrawal',
        description = 'Withdraw at least $10,000 from your bank account.',
        reward = 250,
        requiredLevel = 2
    })

    Debug('Banking quests assigned to player:', source, {
        first_bank_deposit = quest1,
        get_credit_card = quest2,
        big_withdrawal = quest3
    })
end
