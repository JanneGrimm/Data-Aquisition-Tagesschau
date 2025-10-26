using Base.Threads
using HTTP
using Dates
using SMTPClient
using CodecZlib
using Sockets

include("config.jl")
include("sendmail.jl")

println("ENV[\"PORT\"] = ", get(ENV, "PORT", "not set"))

function download_tagesschau_json()
    response = HTTP.get(WEB_API_JSON)

    if response.status == 200
        data = String(response.body)
        timestamp = Dates.format(now(), "yyyy.mm.dd_At_HH:MM:SS")
        filename = joinpath(DATA_DIR, "tagessauger_$(timestamp).json")
        gzipfile = filename * ".gz"    
        open(GzipCompressorStream, gzipfile, "w") do io
            write(io, data)
        end
        println("Fetched and saved in container: $gzipfile")
    else
        println("! ERROR: API does not respond, Status: ", response.status)
        send_email("! Error: No response from API","WEB API does not respond the expected way. Status != 200 ")
    end
end

function run_acquisition_loop()
    while true
        try
            println("Trying to fetch..")
            download_tagesschau_json()
        catch e
            println("! Error during fetch: ", e)
            send_email("! Error: Fetch failed","$e ")
        end
        sleep(FETCH_INTERVAL) 
    end
end

@spawn run_acquisition_loop() # @spawn --run a block of code concurrently on another thread or processor

port = parse(Int, get(ENV, "PORT", "8080"))
println("Starting HTTP server on 0.0.0.0:$port …")

sleep(1)  # small pause to avoid race conditions

HTTP.serve(req -> begin
    println("Received a request!")
    HTTP.Response(200, "Tagessauger is alive")
end, ip"0.0.0.0", port)