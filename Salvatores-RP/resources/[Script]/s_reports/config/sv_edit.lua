---@alias ReportAction
---| 'create_ticket'
---| 'close_ticket'
---| 'send_message'
---| 'go_to'
---| 'bring'
---| 'freeze'

---@param data { action: ReportAction, ticket: { index: integer, author: integer, type: string, title: string, content: string }, source: integer, message: string?  }
function CustomLog(data)
    if data.action == "accept_ticket" then
        exports["DiscordLogs"]:CreateLog({
            category = "arreports",
            title = "Accept Report",
            color = "green",
            players = {
                { id = data.source, role = "Admin" },
            },
            info = {
                { name = "Report ID",       value = data.ticket.index },
                { name = "Report Owner ID", value = tostring(data.ticket.author or "None") },
                { name = "Categoty",        value = tostring(data.ticket.type or "None") },
                { name = "Reason",          value = tostring(data.ticket.content or "None") },
            },
        })
    elseif data.action == "close_ticket" then
        exports["DiscordLogs"]:CreateLog({
            category = "crreports",
            title = "Close Report",
            color = "green",
            players = {
                { id = data.source, role = "Admin" },
            },
            info = {
                { name = "Report ID",       value = data.ticket.index },
                { name = "Report Owner ID", value = tostring(data.ticket.author or "None") },
                { name = "Categoty",        value = tostring(data.ticket.type or "None") },
                { name = "Reason",          value = tostring(data.ticket.content or "None") },
            },
        })
    end
end
