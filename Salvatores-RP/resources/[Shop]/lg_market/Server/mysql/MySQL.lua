function CreateTableMarket(cb)
    MySQL.Async.execute("CREATE TABLE IF NOT EXISTS lg_market(id int AUTO_INCREMENT, name varchar(100), label varchar(100), amount int DEFAULT 1, weight varchar(10), price int, solds int DEFAULT 0, owner varchar(100), identifier varchar(200), PRIMARY KEY(id))", {}, cb)
end

function SelectTableMarket(cb)
    MySQL.Async.fetchAll('SELECT * FROM lg_market', {}, cb)
end

function UpdateTableMarket(id, amount, solds, cb)
    MySQL.Async.execute('UPDATE lg_market SET amount = @amount, solds = @solds WHERE id = @id', {
        ['@amount'] = amount,
        ['@solds'] = solds,
        ['@id'] = id
    }, cb)
end

function DeleteTableMarket(id, cb)
    MySQL.Async.execute('DELETE FROM lg_market WHERE id = @id', {
        ['@id'] = id
    }, cb)
end

function InsertTableMarket(name, label, amount, weight, price, solds, owner, identifier, cb)
    MySQL.Async.insert('INSERT INTO lg_market (name, label, amount, weight, price, solds, owner, identifier) VALUES (@name, @label, @amount, @weight, @price, @solds, @owner, @identifier)',
        {
            ['@name'] = name,
            ['@label'] = label,
            ['@amount'] = amount,
            ['@weight'] = weight,
            ['@price'] = price,
            ['@solds'] = solds,
            ['@owner'] = owner,
            ['@identifier'] = identifier
        }, cb)
end