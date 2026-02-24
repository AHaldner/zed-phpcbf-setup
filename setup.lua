local tool_dir = "tools"
local tmp_dir = ".tmp/zed-phpcbf"
local script_path = tool_dir .. "/zed-phpcbf"
local gitignore_path = ".gitignore"

local function ensure_dir(path)
    local ok, err = os.execute("mkdir -p " .. path)
    if not ok then
        error("Failed to create directory: " .. err)
    end
end

local function write_file_if_missing(path, content)
    local file = io.open(path, "r")
    if file then
        file:close()
        return
    end

    file = io.open(path, "w")
    if not file then
        error("Failed to create file: " .. path)
    end

    file:write(content)
    file:close()
    print("Created file: " .. path)
end

local function ensure_gitignore_entry(entry)
    local file = io.open(gitignore_path, "r")
    if not file then
        error("Failed to open .gitignore: " .. gitignore_path)
    end

    local content = file:read("*a")
    file:close()

    if not content:find(entry, 1, true) then
        file = io.open(gitignore_path, "a")
        if not file then
            error("Failed to open .gitignore for appending: " .. gitignore_path)
        end

        file:write("\n" .. entry .. "\n")
        file:close()
        print("Added to .gitignore: " .. entry)
    end
end

local function read_file(path)
    local file = io.open(path, "r")
    if not file then
        error("Failed to read file: " .. path)
    end
    local content = file:read("*a")
    file:close()
    return content
end

local function main()
    ensure_dir(tool_dir)
    ensure_dir(tmp_dir)

    local script_source = debug.getinfo(1, "S").source:sub(2)
    local script_dir = script_source:match("^(.*[\\/])") or "./"
    local phpcbf_script = read_file(script_dir .. "scripts/phpcbf")

    write_file_if_missing(script_path, phpcbf_script)
    ensure_gitignore_entry(".tmp/")

    os.execute("chmod +x " .. script_path)

    print("Setup completed successfully!")
end

main()
