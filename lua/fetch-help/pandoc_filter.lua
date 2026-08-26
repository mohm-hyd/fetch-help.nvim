local stringify = pandoc.utils.stringify


function Pandoc(doc)
    local tag = doc.meta.fetch_help_tag

    if not tag then
        return doc
    end

    tag = pandoc.utils.stringify(tag)

    local tag_block = pandoc.RawBlock(
        "vimdoc",
        "*" .. tag .. "*"
    )

    local base_prefix = (tag and tag ~= "") and tag or nil
    local items = {}
    for _, block in ipairs(doc.blocks) do
        if block.t == "Header" then
            local text = block.identifier
            if text ~= "" and text:upper() ~= "CONTENTS" then
                local tag_slug = base_prefix and (base_prefix .. "-" .. stringify(text)) or stringify(text)
                local prefix = block.level == 2 and "  " or ""

                local toc_block = pandoc.RawBlock(
                    "vimdoc",
                    "*" .. prefix .. text .. "*"
                )

                table.insert(items, tag_block)
            end
        end

        for i = #items, 1, -1 do
            local item = items[i]
            table.insert(doc.blocks, 1, item)
        end

        table.insert(doc.blocks, 1, tag_block)
        return doc
    end
end
