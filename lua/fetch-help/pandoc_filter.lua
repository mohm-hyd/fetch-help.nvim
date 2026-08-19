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

    table.insert(doc.blocks, 1, tag_block)

    return doc
end
