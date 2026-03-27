function remove_slash(tag, timestamp, record)
    if record["container_name"] ~= nil then
        -- Remove the first character if it is a slash
        record["container_name"] = record["container_name"]:gsub("^/", "")
    end
    return 1, timestamp, record
end