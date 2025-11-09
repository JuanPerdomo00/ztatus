// Copyright (C) 2025  Jakepys
//
//    This program is free software: you can redistribute it and/or modify
///    it under the terms of the GNU General Public License as published by
//    the Free Software Foundation, either version 3 of the License, or
//    (at your option) any later version.
//
//    This program is distributed in the hope that it will be useful,
//    but WITHOUT ANY WARRANTY; without even the implied warranty of
//   MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
//    GNU General Public License for more details.
//   You should have received a copy of the GNU General Public License
//    along with this program.  If not, see <https://www.gnu.org/licenses/>.

const colors = @import("colors.zig");

const c = colors.Color{
    .reset = "\x1b[0m",
    .bold = "\x1b[1m",
    .green = "\x1b[32m",
    .yellow = "\x1b[33m",
    .red = "\x1b[31m",
    .cyan = "\x1b[36m",
    .magent = "\x1b[35m",
};

pub const Status = enum(u16) {
    @"continue" = 100,
    SwitchingProtocols = 101,
    Processing = 102,
    EarlyHints = 103,

    // Success
    OK = 200,
    Created = 201,
    Accepted = 202,
    NonAuthoritativeInformation = 203,
    NoContent = 204,
    ResetContent = 205,
    PartialContent = 206,
    MultiStatus = 207,
    AlreadyReported = 208,
    ImUsed = 226,

    // Redirection
    MultipleChoices = 300,
    MovedPermanently = 301,
    Found = 302,
    SeeOther = 303,
    NotModified = 304,
    UseProxy = 305,
    Unused = 306,
    TemporaryRedirect = 307,
    PermanentRedirect = 308,

    // 4xx Client Error
    BadRequest = 400,
    Unauthorized = 401,
    PaymentRequired = 402,
    Forbidden = 403,
    NotFound = 404,
    MethodNotAllowed = 405,
    NotAcceptable = 406,
    ProxyAuthenticationRequired = 407,
    RequestTimeout = 408,
    Conflict = 409,
    Gone = 410,
    LengthRequired = 411,
    PreconditionFailed = 412,
    ContentTooLarge = 413,
    URITooLong = 414,
    UnsupportedMediaType = 415,
    RangeNotSatisfiable = 416,
    ExpectationFailed = 417,
    ImATeapot = 418,
    MisdirectedRequest = 421,
    UnprocessableContent = 422,
    Locked = 423,
    FailedDependency = 424,
    TooEarly = 425,
    UpgradeRequired = 426,
    PreconditionRequired = 428,
    TooManyRequests = 429,
    RequestHeaderFieldsTooLarge = 431,
    UnavailableForLegalReasons = 451,

    // Server Error
    InternalServerError = 500,
    NotImplemented = 501,
    BadGateway = 502,
    ServiceUnavailable = 503,
    GatewayTimeout = 504,
    HTTPVersionNotSupported = 505,
    VariantAlsoNegotiates = 506,
    InsufficientStorage = 507,
    LoopDetected = 508,
    NotExtended = 510,
    NetworkAuthenticationRequired = 511,

    // All HTTP status code descriptions and meanings were taken from the official MDN Web Docs:
    // https://developer.mozilla.org/en-US/docs/Web/HTTP/Reference/Status
    //
    // This is the authoritative reference for HTTP status codes, maintained by Mozilla,
    // and reflects the standards defined in the relevant RFCs (such as RFC 9110).

    pub fn meaning_en(self: Status) []const u8 {
        return switch (self) {
            .@"continue" => c.yellow ++ "100" ++ c.reset ++ c.magent ++ " Continue\n" ++ c.reset ++
                \\ This interim response indicates that the client should continue the request or ignore the response if
                \\ the request is already finished.
            ++ "\n",
            .SwitchingProtocols => c.yellow ++ "101" ++ c.reset ++ c.magent ++ " Switching Protocols\n" ++ c.reset ++
                \\ This code is sent in response to an
            ++ c.green ++ "Upgrade" ++ c.reset ++
                \\ request header from the client and indicates the
                \\ protocol the server is switching to.
            ++ "\n",
            .Processing => c.yellow ++ "102" ++ c.reset ++ c.magent ++ " Processing\n" ++ c.reset ++
                \\ This code was used in
            ++ c.green ++ "WebDAV" ++ c.reset ++
                \\ contexts to indicate that a request has been received by the server,
                \\ but no status was available at the time of the response.
            ++ "\n",
            .EarlyHints => c.yellow ++ "103" ++ c.reset ++ c.magent ++ " Early Hints\n" ++ c.reset ++
                \\ This status code is primarily intended to be used with the
            ++ c.green ++ "Link" ++ c.reset ++
                \\ header,
                \\ letting the user agent start
            ++ c.green ++ "preloading" ++ c.reset ++
                \\ resources while the server prepares
                \\ a response or
            ++ c.green ++ "preconnect" ++ c.reset ++
                \\ to an origin from which the page will need resources.
            ++ "\n",
            .OK => c.yellow ++ "200" ++ c.reset ++ c.magent ++ " OK\n" ++ c.reset ++
                \\ The request succeeded. The result and meaning of "success" depends on the HTTP method:
                \\
                \\ *
            ++ c.green ++ "GET" ++ c.reset ++
                \\: The resource has been fetched and transmitted in the message body.
                \\
                \\ *
            ++ c.green ++ "HEAD" ++ c.reset ++
                \\: Representation headers are included in the response without any message body.
                \\
                \\ *
            ++ c.green ++ "PUT" ++ c.reset ++ " or " ++ c.green ++ "POST" ++ c.reset ++
                \\: The resource describing the result of the action is transmitted in the message body.
                \\
                \\ *
            ++ c.green ++ "TRACE" ++ c.reset ++
                \\: The message body contains the request as received by the server.
            ++ "\n",
            .Created => c.yellow ++ "201" ++ c.reset ++ c.magent ++ " Created\n" ++ c.reset ++
                \\ The request succeeded, and a new resource was created as a result.
                \\ This is typically the response sent after
            ++ c.green ++ "POST" ++ c.reset ++
                \\ requests, or some
            ++ c.green ++ "PUT" ++ c.reset ++
                \\ requests.
            ++ "\n",
            .Accepted => c.yellow ++ "202" ++ c.reset ++ c.magent ++ " Accepted\n" ++ c.reset ++
                \\ The request has been received but not yet acted upon. It is noncommittal, since there is no way in HTTP
                \\ to later send an asynchronous response indicating the outcome of the request. It is intended for cases
                \\ where another process or server handles the request, or for batch processing.
            ++ "\n",
            .NonAuthoritativeInformation => c.yellow ++ "203" ++ c.reset ++ c.magent ++ " Non-Authoritative Information\n" ++ c.reset ++
                \\ This response code means the returned metadata is not exactly the same as is available from the origin
                \\ server, but is collected from a local or a third-party copy. This is mostly used for mirrors or backups
                \\ of another resource. Except for that specific case, the
            ++ c.green ++ "200 OK" ++ c.reset ++
                \\ response is preferred to this status.
            ++ "\n",
            .NoContent => c.yellow ++ "204" ++ c.reset ++ c.magent ++ " No Content\n" ++ c.reset ++
                \\ There is no content to send for this request, but the headers are useful. The user agent may update
                \\ its cached headers for this resource with the new ones.
            ++ "\n",
            .ResetContent => c.yellow ++ "205" ++ c.reset ++ c.magent ++ " Reset Content\n" ++ c.reset ++
                \\ Tells the user agent to reset the document which sent this request.
            ++ "\n",
            .PartialContent => c.yellow ++ "206" ++ c.reset ++ c.magent ++ " Partial Content\n" ++ c.reset ++
                \\ This response code is used in response to a range request when the client has requested a part or
                \\ parts of a resource.
            ++ "\n",
            .MultiStatus => c.yellow ++ "207" ++ c.reset ++ c.magent ++ " Multi-Status (WebDAV)\n" ++ c.reset ++
                \\ Conveys information about multiple resources, for situations where multiple status codes might be
                \\ appropriate.
            ++ "\n",
            .AlreadyReported => c.yellow ++ "208" ++ c.reset ++ c.magent ++ " Already Reported (WebDAV)\n" ++ c.reset ++
                \\ Used inside a <dav:propstat> response element to avoid repeatedly enumerating the internal members
                \\ of multiple bindings to the same collection.
            ++ "\n",
            .ImUsed => c.yellow ++ "226" ++ c.reset ++ c.magent ++ " IM Used (HTTP Delta encoding)\n" ++ c.reset ++
                \\ The server has fulfilled a
            ++ c.green ++ "GET" ++ c.reset ++
                \\ request for the resource, and the response is a representation of the result of one or more
                \\ instance-manipulations applied to the current instance.
            ++ "\n",
            .MultipleChoices => c.yellow ++ "300" ++ c.reset ++ c.magent ++ " Multiple Choices\n" ++ c.reset ++
                \\ In agent-driven content negotiation, the request has more than one possible response and the user
                \\ agent or user should choose one of them. There is no standardized way for clients to automatically
                \\ choose one of the responses, so this is rarely used.
            ++ "\n",
            .MovedPermanently => c.yellow ++ "301" ++ c.reset ++ c.magent ++ " Moved Permanently\n" ++ c.reset ++
                \\ The URL of the requested resource has been changed permanently. The new URL is given in the response.
            ++ "\n",
            .Found => c.yellow ++ "302" ++ c.reset ++ c.magent ++ " Found\n" ++ c.reset ++
                \\ This response code means that the URI of requested resource has been changed temporarily. Further
                \\ changes in the URI might be made in the future, so the same URI should be used by the client in
                \\ future requests.
            ++ "\n",
            .SeeOther => c.yellow ++ "303" ++ c.reset ++ c.magent ++ " See Other\n" ++ c.reset ++
                \\ The server sent this response to direct the client to get the requested resource at another URI
                \\ with a
            ++ c.green ++ "GET" ++ c.reset ++
                \\ request.
            ++ "\n",
            .NotModified => c.yellow ++ "304" ++ c.reset ++ c.magent ++ " Not Modified\n" ++ c.reset ++
                \\ This is used for caching purposes. It tells the client that the response has not been modified,
                \\ so the client can continue to use the same cached version of the response.
            ++ "\n",
            .UseProxy => c.yellow ++ "305" ++ c.reset ++ c.magent ++ " Use Proxy Deprecated\n" ++ c.reset ++
                \\ Defined in a previous version of the HTTP specification to indicate that a requested response must
                \\ be accessed by a proxy. It has been deprecated due to security concerns regarding in-band
                \\ configuration of a proxy.
            ++ "\n",
            .Unused => c.yellow ++ "306" ++ c.reset ++ c.magent ++ " Unused\n" ++ c.reset ++
                \\ This response code is no longer used; but is reserved. It was used in a previous version of the
                \\ HTTP/1.1 specification.
            ++ "\n",
            .TemporaryRedirect => c.yellow ++ "307" ++ c.reset ++ c.magent ++ " Temporary Redirect\n" ++ c.reset ++
                \\ The server sends this response to direct the client to get the requested resource at another URI
                \\ with the same method that was used in the prior request. This has the same semantics as the
            ++ c.green ++ "302 Found" ++ c.reset ++
                \\ response code, with the exception that the user agent must not change the HTTP method used:
                \\ if a
            ++ c.green ++ "POST" ++ c.reset ++
                \\ was used in the first request, a
            ++ c.green ++ "POST" ++ c.reset ++
                \\ must be used in the redirected request.
            ++ "\n",
            .PermanentRedirect => c.yellow ++ "308" ++ c.reset ++ c.magent ++ " Permanent Redirect\n" ++ c.reset ++
                \\ This means that the resource is now permanently located at another URI, specified by the
            ++ c.green ++ "Location" ++ c.reset ++
                \\ response header. This has the same semantics as the
            ++ c.green ++ "301 Moved Permanently" ++ c.reset ++
                \\ HTTP response code, with the exception that the user agent must not change the HTTP method used:
                \\ if a
            ++ c.green ++ "POST" ++ c.reset ++
                \\ was used in the first request, a
            ++ c.green ++ "POST" ++ c.reset ++
                \\ must be used in the second request.
            ++ "\n",
            .BadRequest => c.yellow ++ "400" ++ c.reset ++ c.magent ++ " Bad Request\n" ++ c.reset ++
                \\ The server cannot or will not process the request due to something that is perceived to be a client
                \\ error (e.g., malformed request syntax, invalid request message framing, or deceptive request routing).
            ++ "\n",
            .Unauthorized => c.yellow ++ "401" ++ c.reset ++ c.magent ++ " Unauthorized\n" ++ c.reset ++
                \\ Although the HTTP standard specifies "unauthorized", semantically this response means "unauthenticated".
                \\ That is, the client must authenticate itself to get the requested response.
            ++ "\n",
            .PaymentRequired => c.yellow ++ "402" ++ c.reset ++ c.magent ++ " Payment Required\n" ++ c.reset ++
                \\ The initial purpose of this code was for digital payment systems, however this status code is rarely
                \\ used and no standard convention exists.
            ++ "\n",
            .Forbidden => c.yellow ++ "403" ++ c.reset ++ c.magent ++ " Forbidden\n" ++ c.reset ++
                \\ The client does not have access rights to the content; that is, it is unauthorized, so the server is
                \\ refusing to give the requested resource. Unlike
            ++ c.green ++ "401 Unauthorized" ++ c.reset ++
                \\, the client's identity is known to the server.
            ++ "\n",
            .NotFound => c.yellow ++ "404" ++ c.reset ++ c.magent ++ " Not Found\n" ++ c.reset ++
                \\ The server cannot find the requested resource. In the browser, this means the URL is not recognized.
                \\ In an API, this can also mean that the endpoint is valid but the resource itself does not exist.
                \\ Servers may also send this response instead of
            ++ c.green ++ "403 Forbidden" ++ c.reset ++
                \\ to hide the existence of a resource from an unauthorized client. This response code is probably the
                \\ most well known due to its frequent occurrence on the web.
            ++ "\n",
            .MethodNotAllowed => c.yellow ++ "405" ++ c.reset ++ c.magent ++ " Method Not Allowed\n" ++ c.reset ++
                \\ The request method is known by the server but is not supported by the target resource. For example,
                \\ an API may not allow
            ++ c.green ++ "DELETE" ++ c.reset ++
                \\ on a resource, or the
            ++ c.green ++ "TRACE" ++ c.reset ++
                \\ method entirely.
            ++ "\n",
            .NotAcceptable => c.yellow ++ "406" ++ c.reset ++ c.magent ++ " Not Acceptable\n" ++ c.reset ++
                \\ This response is sent when the web server, after performing server-driven content negotiation,
                \\ doesn't find any content that conforms to the criteria given by the user agent.
            ++ "\n",
            .ProxyAuthenticationRequired => c.yellow ++ "407" ++ c.reset ++ c.magent ++ " Proxy Authentication Required\n" ++ c.reset ++
                \\ This is similar to
            ++ c.green ++ "401 Unauthorized" ++ c.reset ++
                \\ but authentication is needed to be done by a proxy.
            ++ "\n",
            .RequestTimeout => c.yellow ++ "408" ++ c.reset ++ c.magent ++ " Request Timeout\n" ++ c.reset ++
                \\ This response is sent on an idle connection by some servers, even without any previous request by
                \\ the client. It means that the server would like to shut down this unused connection. This response
                \\ is used much more since some browsers use HTTP pre-connection mechanisms to speed up browsing.
                \\ Some servers may shut down a connection without sending this message.
            ++ "\n",
            .Conflict => c.yellow ++ "409" ++ c.reset ++ c.magent ++ " Conflict\n" ++ c.reset ++
                \\ This response is sent when a request conflicts with the current state of the server. In WebDAV
                \\ remote web authoring,
            ++ c.green ++ "409" ++ c.reset ++
                \\ responses are errors sent to the client so that a user might be able to resolve a conflict and
                \\ resubmit the request.
            ++ "\n",
            .Gone => c.yellow ++ "410" ++ c.reset ++ c.magent ++ " Gone\n" ++ c.reset ++
                \\ This response is sent when the requested content has been permanently deleted from server, with no
                \\ forwarding address. Clients are expected to remove their caches and links to the resource. The HTTP
                \\ specification intends this status code to be used for "limited-time, promotional services". APIs
                \\ should not feel compelled to indicate resources that have been deleted with this status code.
            ++ "\n",
            .LengthRequired => c.yellow ++ "411" ++ c.reset ++ c.magent ++ " Length Required\n" ++ c.reset ++
                \\ Server rejected the request because the
            ++ c.green ++ "Content-Length" ++ c.reset ++
                \\ header field is not defined and the server requires it.
            ++ "\n",
            .PreconditionFailed => c.yellow ++ "412" ++ c.reset ++ c.magent ++ " Precondition Failed\n" ++ c.reset ++
                \\ In conditional requests, the client has indicated preconditions in its headers which the server
                \\ does not meet.
            ++ "\n",
            .ContentTooLarge => c.yellow ++ "413" ++ c.reset ++ c.magent ++ " Content Too Large\n" ++ c.reset ++
                \\ The request body is larger than limits defined by server. The server might close the connection or
                \\ return a
            ++ c.green ++ "Retry-After" ++ c.reset ++
                \\ header field.
            ++ "\n",
            .URITooLong => c.yellow ++ "414" ++ c.reset ++ c.magent ++ " URI Too Long\n" ++ c.reset ++
                \\ The URI requested by the client is longer than the server is willing to interpret.
            ++ "\n",
            .UnsupportedMediaType => c.yellow ++ "415" ++ c.reset ++ c.magent ++ " Unsupported Media Type\n" ++ c.reset ++
                \\ The media format of the requested data is not supported by the server, so the server is rejecting
                \\ the request.
            ++ "\n",
            .RangeNotSatisfiable => c.yellow ++ "416" ++ c.reset ++ c.magent ++ " Range Not Satisfiable\n" ++ c.reset ++
                \\ The ranges specified by the
            ++ c.green ++ "Range" ++ c.reset ++
                \\ header field in the request cannot be fulfilled. It's possible that the range is outside the size
                \\ of the target resource's data.
            ++ "\n",
            .ExpectationFailed => c.yellow ++ "417" ++ c.reset ++ c.magent ++ " Expectation Failed\n" ++ c.reset ++
                \\ This response code means the expectation indicated by the
            ++ c.green ++ "Expect" ++ c.reset ++
                \\ request header field cannot be met by the server.
            ++ "\n",
            .ImATeapot => c.yellow ++ "418" ++ c.reset ++ c.magent ++ " I'm a teapot\n" ++ c.reset ++
                \\ The server refuses the attempt to brew coffee with a teapot.
            ++ "\n",
            .MisdirectedRequest => c.yellow ++ "421" ++ c.reset ++ c.magent ++ " Misdirected Request\n" ++ c.reset ++
                \\ The request was directed at a server that is not able to produce a response. This can be sent by a
                \\ server that is not configured to produce responses for the combination of scheme and authority that
                \\ are included in the request URI.
            ++ "\n",
            .UnprocessableContent => c.yellow ++ "422" ++ c.reset ++ c.magent ++ " Unprocessable Content (WebDAV)\n" ++ c.reset ++
                \\ The request was well-formed but was unable to be followed due to semantic errors.
            ++ "\n",
            .Locked => c.yellow ++ "423" ++ c.reset ++ c.magent ++ " Locked (WebDAV)\n" ++ c.reset ++
                \\ The resource that is being accessed is locked.
            ++ "\n",
            .FailedDependency => c.yellow ++ "424" ++ c.reset ++ c.magent ++ " Failed Dependency (WebDAV)\n" ++ c.reset ++
                \\ The request failed due to failure of a previous request.
            ++ "\n",
            .TooEarly => c.yellow ++ "425" ++ c.reset ++ c.magent ++ " Too Early Experimental\n" ++ c.reset ++
                \\ Indicates that the server is unwilling to risk processing a request that might be replayed.
            ++ "\n",
            .UpgradeRequired => c.yellow ++ "426" ++ c.reset ++ c.magent ++ " Upgrade Required\n" ++ c.reset ++
                \\ The server refuses to perform the request using the current protocol but might be willing to do so
                \\ after the client upgrades to a different protocol. The server sends an
            ++ c.green ++ "Upgrade" ++ c.reset ++
                \\ header in a
            ++ c.green ++ "426" ++ c.reset ++
                \\ response to indicate the required protocol(s).
            ++ "\n",
            .PreconditionRequired => c.yellow ++ "428" ++ c.reset ++ c.magent ++ " Precondition Required\n" ++ c.reset ++
                \\ The origin server requires the request to be conditional. This response is intended to prevent the
                \\ 'lost update' problem, where a client
            ++ c.green ++ "GET" ++ c.reset ++
                \\s a resource's state, modifies it and
            ++ c.green ++ "PUT" ++ c.reset ++
                \\s it back to the server, when meanwhile a third party has modified the state on the server, leading
                \\ to a conflict.
            ++ "\n",
            .TooManyRequests => c.yellow ++ "429" ++ c.reset ++ c.magent ++ " Too Many Requests\n" ++ c.reset ++
                \\ The user has sent too many requests in a given amount of time (rate limiting).
            ++ "\n",
            .RequestHeaderFieldsTooLarge => c.yellow ++ "431" ++ c.reset ++ c.magent ++ " Request Header Fields Too Large\n" ++ c.reset ++
                \\ The server is unwilling to process the request because its header fields are too large. The request
                \\ may be resubmitted after reducing the size of the request header fields.
            ++ "\n",
            .UnavailableForLegalReasons => c.yellow ++ "451" ++ c.reset ++ c.magent ++ " Unavailable For Legal Reasons\n" ++ c.reset ++
                \\ The user agent requested a resource that cannot legally be provided, such as a web page censored by
                \\ a government.
            ++ "\n",
            .InternalServerError => c.yellow ++ "500" ++ c.reset ++ c.magent ++ " Internal Server Error\n" ++ c.reset ++
                \\ The server has encountered a situation it does not know how to handle. This error is generic,
                \\ indicating that the server cannot find a more appropriate
            ++ c.green ++ "5XX" ++ c.reset ++
                \\ status code to respond with.
            ++ "\n",
            .NotImplemented => c.yellow ++ "501" ++ c.reset ++ c.magent ++ " Not Implemented\n" ++ c.reset ++
                \\ The request method is not supported by the server and cannot be handled. The only methods that
                \\ servers are required to support (and therefore that must not return this code) are
            ++ c.green ++ "GET" ++ c.reset ++
                \\ and
            ++ c.green ++ "HEAD" ++ c.reset ++ "\n",
            .BadGateway => c.yellow ++ "502" ++ c.reset ++ c.magent ++ " Bad Gateway\n" ++ c.reset ++
                \\ This error response means that the server, while working as a gateway to get a response needed to
                \\ handle the request, got an invalid response.
            ++ "\n",
            .ServiceUnavailable => c.yellow ++ "503" ++ c.reset ++ c.magent ++ " Service Unavailable\n" ++ c.reset ++
                \\ The server is not ready to handle the request. Common causes are a server that is down for
                \\ maintenance or that is overloaded. Note that together with this response, a user-friendly page
                \\ explaining the problem should be sent. This response should be used for temporary conditions and
                \\ the
            ++ c.green ++ "Retry-After" ++ c.reset ++
                \\ HTTP header should, if possible, contain the estimated time before the recovery of the service.
                \\ The webmaster must also take care about the caching-related headers that are sent along with this
                \\ response, as these temporary condition responses should usually not be cached.
            ++ "\n",
            .GatewayTimeout => c.yellow ++ "504" ++ c.reset ++ c.magent ++ " Gateway Timeout\n" ++ c.reset ++
                \\ This error response is given when the server is acting as a gateway and cannot get a response in time.
            ++ "\n",
            .HTTPVersionNotSupported => c.yellow ++ "505" ++ c.reset ++ c.magent ++ " HTTP Version Not Supported\n" ++ c.reset ++
                \\ The HTTP version used in the request is not supported by the server.
            ++ "\n",
            .VariantAlsoNegotiates => c.yellow ++ "506" ++ c.reset ++ c.magent ++ " Variant Also Negotiates\n" ++ c.reset ++
                \\ The server has an internal configuration error: during content negotiation, the chosen variant is
                \\ configured to engage in content negotiation itself, which results in circular references when
                \\ creating responses.
            ++ "\n",
            .InsufficientStorage => c.yellow ++ "507" ++ c.reset ++ c.magent ++ " Insufficient Storage (WebDAV)\n" ++ c.reset ++
                \\ The method could not be performed on the resource because the server is unable to store the
                \\ representation needed to successfully complete the request.
            ++ "\n",
            .LoopDetected => c.yellow ++ "508" ++ c.reset ++ c.magent ++ " Loop Detected (WebDAV)\n" ++ c.reset ++
                \\ The server detected an infinite loop while processing the request.
            ++ "\n",
            .NotExtended => c.yellow ++ "510" ++ c.reset ++ c.magent ++ " Not Extended\n" ++ c.reset ++
                \\ The client request declares an HTTP Extension (RFC 2774) that should be used to process the request,
                \\ but the extension is not supported.
            ++ "\n",
            .NetworkAuthenticationRequired => c.yellow ++ "511" ++ c.reset ++ c.magent ++ " Network Authentication Required\n" ++ c.reset ++
                \\ Indicates that the client needs to authenticate to gain network access.
            ++ "\n",
        };
    }
};
