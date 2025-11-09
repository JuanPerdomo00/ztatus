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

const std = @import("std");
const ztatus = @import("ztatus");
const Status = @import("statuscode.zig").Status;

pub fn main() !u8 {
    var gpa = std.heap.GeneralPurposeAllocator(.{}){};
    defer _ = gpa.deinit();
    const alloc = gpa.allocator();

    const args = try std.process.argsAlloc(alloc);
    defer std.process.argsFree(alloc, args);

    if (args.len < 2) {
        std.debug.print("Use: {s} [code]\n", .{args[0]});
        return 1;
    }

    const statusCode = args[1];

    const numStatus = std.fmt.parseInt(u16, statusCode, 10) catch {
        std.debug.print("Num invalid", .{});
        return 1;
    };

    switch (numStatus) {
        100 => std.debug.print("{s}", .{Status.meaning_en(Status.@"continue")}),
        101 => std.debug.print("{s}", .{Status.meaning_en(Status.SwitchingProtocols)}),
        102 => std.debug.print("{s}", .{Status.meaning_en(Status.Processing)}),
        103 => std.debug.print("{s}", .{Status.meaning_en(Status.EarlyHints)}),
        200 => std.debug.print("{s}", .{Status.meaning_en(Status.OK)}),
        201 => std.debug.print("{s}", .{Status.meaning_en(Status.Created)}),
        202 => std.debug.print("{s}", .{Status.meaning_en(Status.Accepted)}),
        203 => std.debug.print("{s}", .{Status.meaning_en(Status.NonAuthoritativeInformation)}),
        204 => std.debug.print("{s}", .{Status.meaning_en(Status.NoContent)}),
        205 => std.debug.print("{s}", .{Status.meaning_en(Status.ResetContent)}),
        206 => std.debug.print("{s}", .{Status.meaning_en(Status.PartialContent)}),
        207 => std.debug.print("{s}", .{Status.meaning_en(Status.MultiStatus)}),
        208 => std.debug.print("{s}", .{Status.meaning_en(Status.AlreadyReported)}),
        226 => std.debug.print("{s}", .{Status.meaning_en(Status.ImUsed)}),
        300 => std.debug.print("{s}", .{Status.meaning_en(Status.MultipleChoices)}),
        301 => std.debug.print("{s}", .{Status.meaning_en(Status.MovedPermanently)}),
        302 => std.debug.print("{s}", .{Status.meaning_en(Status.Found)}),
        303 => std.debug.print("{s}", .{Status.meaning_en(Status.SeeOther)}),
        304 => std.debug.print("{s}", .{Status.meaning_en(Status.NotModified)}),
        305 => std.debug.print("{s}", .{Status.meaning_en(Status.UseProxy)}),
        306 => std.debug.print("{s}", .{Status.meaning_en(Status.Unused)}),
        307 => std.debug.print("{s}", .{Status.meaning_en(Status.TemporaryRedirect)}),
        308 => std.debug.print("{s}", .{Status.meaning_en(Status.PermanentRedirect)}),
        400 => std.debug.print("{s}", .{Status.meaning_en(Status.BadRequest)}),
        401 => std.debug.print("{s}", .{Status.meaning_en(Status.Unauthorized)}),
        402 => std.debug.print("{s}", .{Status.meaning_en(Status.PaymentRequired)}),
        403 => std.debug.print("{s}", .{Status.meaning_en(Status.Forbidden)}),
        404 => std.debug.print("{s}", .{Status.meaning_en(Status.NotFound)}),
        405 => std.debug.print("{s}", .{Status.meaning_en(Status.MethodNotAllowed)}),
        406 => std.debug.print("{s}", .{Status.meaning_en(Status.NotAcceptable)}),
        407 => std.debug.print("{s}", .{Status.meaning_en(Status.ProxyAuthenticationRequired)}),
        408 => std.debug.print("{s}", .{Status.meaning_en(Status.RequestTimeout)}),
        409 => std.debug.print("{s}", .{Status.meaning_en(Status.Conflict)}),
        410 => std.debug.print("{s}", .{Status.meaning_en(Status.Gone)}),
        411 => std.debug.print("{s}", .{Status.meaning_en(Status.LengthRequired)}),
        412 => std.debug.print("{s}", .{Status.meaning_en(Status.PreconditionFailed)}),
        413 => std.debug.print("{s}", .{Status.meaning_en(Status.ContentTooLarge)}),
        414 => std.debug.print("{s}", .{Status.meaning_en(Status.URITooLong)}),
        415 => std.debug.print("{s}", .{Status.meaning_en(Status.UnsupportedMediaType)}),
        416 => std.debug.print("{s}", .{Status.meaning_en(Status.RangeNotSatisfiable)}),
        417 => std.debug.print("{s}", .{Status.meaning_en(Status.ExpectationFailed)}),
        418 => std.debug.print("{s}", .{Status.meaning_en(Status.ImATeapot)}),
        421 => std.debug.print("{s}", .{Status.meaning_en(Status.MisdirectedRequest)}),
        422 => std.debug.print("{s}", .{Status.meaning_en(Status.UnprocessableContent)}),
        423 => std.debug.print("{s}", .{Status.meaning_en(Status.Locked)}),
        424 => std.debug.print("{s}", .{Status.meaning_en(Status.FailedDependency)}),
        425 => std.debug.print("{s}", .{Status.meaning_en(Status.TooEarly)}),
        426 => std.debug.print("{s}", .{Status.meaning_en(Status.UpgradeRequired)}),
        428 => std.debug.print("{s}", .{Status.meaning_en(Status.PreconditionRequired)}),
        429 => std.debug.print("{s}", .{Status.meaning_en(Status.TooManyRequests)}),
        431 => std.debug.print("{s}", .{Status.meaning_en(Status.RequestHeaderFieldsTooLarge)}),
        451 => std.debug.print("{s}", .{Status.meaning_en(Status.UnavailableForLegalReasons)}),
        500 => std.debug.print("{s}", .{Status.meaning_en(Status.InternalServerError)}),
        501 => std.debug.print("{s}", .{Status.meaning_en(Status.NotImplemented)}),
        502 => std.debug.print("{s}", .{Status.meaning_en(Status.BadGateway)}),
        503 => std.debug.print("{s}", .{Status.meaning_en(Status.ServiceUnavailable)}),
        504 => std.debug.print("{s}", .{Status.meaning_en(Status.GatewayTimeout)}),
        505 => std.debug.print("{s}", .{Status.meaning_en(Status.HTTPVersionNotSupported)}),
        506 => std.debug.print("{s}", .{Status.meaning_en(Status.VariantAlsoNegotiates)}),
        507 => std.debug.print("{s}", .{Status.meaning_en(Status.InsufficientStorage)}),
        508 => std.debug.print("{s}", .{Status.meaning_en(Status.LoopDetected)}),
        510 => std.debug.print("{s}", .{Status.meaning_en(Status.NotExtended)}),
        511 => std.debug.print("{s}", .{Status.meaning_en(Status.NetworkAuthenticationRequired)}),
        else => std.debug.print("No status code\n", .{}),
    }
    return 0;
}
