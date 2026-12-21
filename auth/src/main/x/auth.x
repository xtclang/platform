/**
 * This module contains an REST API endpoint that provides user authentication management
 * functionality to web applications that are hosted on the platform.
 *
 * Additionally, it contains a command line tool that communicates with the [UserEndpoint] web
 * service. To run it, use the following command:
 *
 *      xtc run auth.xqiz.it [server URI]
 */
@webcli.TerminalApp("User Authentication Management Tool", "auth> ", auth=Password)
module auth.xqiz.it {
    package convert import convert.xtclang.org;
    package json    import json.xtclang.org;
    package sec     import sec.xtclang.org;
    package web     import web.xtclang.org;
    package webauth import webauth.xtclang.org;
    package webcli  import webcli.xtclang.org;

    import web.*;
    import web.responses.SimpleResponse;

    /**
     * Create a "redirect" response.
     */
    static ResponseOut redirectTo(String|Uri url, HttpStatus redirectCode = PermanentRedirect) {
        ResponseOut response = new SimpleResponse(redirectCode);
        response.header[Header.Location] = url.is(String) ? url : url.toString();
        return response;
    }
}