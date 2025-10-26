using Dates
using SMTPClient
using Base: run

const EMAIL_SENDER = "tagessauger@gmail.com"
const APP_PASSWORD = "zdvqwqatenaxhdnj"

function send_email(s::String, m::String)
    formatted_date = Dates.format(now(), "yyyy.mm.dd_At_HH:MM:SS")

    opt = SendOptions(
      isSSL = true,
      username = EMAIL_SENDER,
      passwd = APP_PASSWORD)

    body = IOBuffer(
      "Date: $formatted_date\r\n" *
      "From: Tagessauger < $EMAIL_SENDER >\r\n" *
      "To: $EMAIL_RECIPIENTS \r\n" *
      "Subject: $s\r\n" *
      "\r\n" *
      "$m\r\n")
    url = "smtps://smtp.gmail.com:465"
    rcpt = EMAIL_RECIPIENTS
    from = EMAIL_SENDER
    resp = send(url, rcpt, from, body, opt)
end