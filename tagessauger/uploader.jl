using Dates
using SMTPClient
using Base: run
using Glob

include("config.jl")
include("sendmail.jl")

function upload_to_remote(path::String)
    println("Uploading $path → $RCLONE_REMOTE …")
    try
        run(`rclone copy $path $RCLONE_REMOTE`)
        println("Upload successful: $path")
        send_email("Upload successful", "Tagessauger successfully uploaded new json file to google drive")
        rm(path; force=true)
    catch err
        println("! ERROR upload failed: ", err)
        send_email("! ERROR upload failed", "Tagessauger failed uploading to google drive: $err")
    end
end

function check_new_files()
    while true
        files = Glob.glob("*.gz", DATA_DIR)
        for file in files
            println("Uploader found a new file in container: ", file)
            filepath = joinpath(DATA_DIR, file)
            upload_to_remote(filepath)
        end
        sleep(UPLOAD_INTERVAL)
    end
end

check_new_files()